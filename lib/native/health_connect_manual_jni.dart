import 'package:jni/jni.dart';

final class HealthConnectPlatformJni {
  static const permissionRequestCode = 1037;
  static const providerPackageName = 'com.google.android.apps.healthdata';

  static final _buildVersionClass = JClass.forName('android/os/Build\$VERSION');
  static final _buildVersionCodesClass = JClass.forName(
    'android/os/Build\$VERSION_CODES',
  );
  static final _intentClass = JClass.forName('android/content/Intent');
  static final _uriClass = JClass.forName('android/net/Uri');
  static final _activityCompatClass = JClass.forName(
    'androidx/core/app/ActivityCompat',
  );
  static final _jvmClassMappingClass = JClass.forName(
    'kotlin/jvm/JvmClassMappingKt',
  );

  static final _sdkIntField = _buildVersionClass.staticFieldId('SDK_INT', 'I');
  static final _upsideDownCakeField = _buildVersionCodesClass.staticFieldId(
    'UPSIDE_DOWN_CAKE',
    'I',
  );
  static final _actionViewField = _intentClass.staticFieldId(
    'ACTION_VIEW',
    'Ljava/lang/String;',
  );
  static final _flagActivityNewTaskField = _intentClass.staticFieldId(
    'FLAG_ACTIVITY_NEW_TASK',
    'I',
  );

  static final _intentStringCtor = _intentClass.constructorId(
    '(Ljava/lang/String;)V',
  );
  static final _intentAddFlags = _intentClass.instanceMethodId(
    'addFlags',
    '(I)Landroid/content/Intent;',
  );
  static final _intentSetPackage = _intentClass.instanceMethodId(
    'setPackage',
    '(Ljava/lang/String;)Landroid/content/Intent;',
  );
  static final _intentSetData = _intentClass.instanceMethodId(
    'setData',
    '(Landroid/net/Uri;)Landroid/content/Intent;',
  );
  static final _intentPutExtraBool = _intentClass.instanceMethodId(
    'putExtra',
    '(Ljava/lang/String;Z)Landroid/content/Intent;',
  );
  static final _intentPutExtraString = _intentClass.instanceMethodId(
    'putExtra',
    '(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;',
  );
  static final _uriParse = _uriClass.staticMethodId(
    'parse',
    '(Ljava/lang/String;)Landroid/net/Uri;',
  );
  static final _getKotlinClass = _jvmClassMappingClass.staticMethodId(
    'getKotlinClass',
    '(Ljava/lang/Class;)Lkotlin/reflect/KClass;',
  );
  static final _requestHealthPermissions = _activityCompatClass.staticMethodId(
    'requestPermissions',
    '(Landroid/app/Activity;[Ljava/lang/String;I)V',
  );
  static final _activityResultContractClass = JClass.forName(
    'androidx/activity/result/contract/ActivityResultContract',
  );
  static final _createIntent = _activityResultContractClass.instanceMethodId(
    'createIntent',
    '(Landroid/content/Context;Ljava/lang/Object;)Landroid/content/Intent;',
  );

  static int get sdkInt => _sdkIntField.get(_buildVersionClass, jint.type);

  static int get upsideDownCake =>
      _upsideDownCakeField.get(_buildVersionCodesClass, jint.type);

  static int get flagActivityNewTask =>
      _flagActivityNewTaskField.get(_intentClass, jint.type);

  static JObject recordKClass(String javaClassName) => using((arena) {
    final javaClass = JClass.forName(javaClassName)..releasedBy(arena);
    return _getKotlinClass.call(_jvmClassMappingClass, JObject.type, <dynamic>[
      javaClass,
    ]);
  });

  static JObject parseUri(String value) => using((arena) {
    final text = value.toJString()..releasedBy(arena);
    return _uriParse.call(_uriClass, JObject.type, <dynamic>[text]);
  });

  static JObject newActionViewIntent() => using((arena) {
    final action = _actionViewField.get(_intentClass, JString.type)
      ..releasedBy(arena);
    return _intentStringCtor.call<JObject>(_intentClass, <dynamic>[action]);
  });

  static void addNewTaskFlag(JObject intent) {
    using((arena) {
      final updated = _intentAddFlags.callNullable(
        intent,
        JObject.type,
        <dynamic>[flagActivityNewTask],
      );
      updated?.releasedBy(arena);
    });
  }

  static JObject createActivityResultIntent(
    JObject contract,
    JObject context,
    JObject input,
  ) => _createIntent.call(contract, JObject.type, <dynamic>[context, input]);

  static void requestHealthPermissions(
    JObject activity,
    JArray<JString> permissions,
    int requestCode,
  ) {
    _requestHealthPermissions.call(_activityCompatClass, jvoid.type, <dynamic>[
      activity,
      permissions,
      JValueInt(requestCode),
    ]);
  }

  static void setPackage(JObject intent, String packageName) {
    using((arena) {
      final text = packageName.toJString()..releasedBy(arena);
      final updated = _intentSetPackage.callNullable(
        intent,
        JObject.type,
        <dynamic>[text],
      );
      updated?.releasedBy(arena);
    });
  }

  static void setData(JObject intent, JObject uri) {
    using((arena) {
      final updated = _intentSetData.callNullable(
        intent,
        JObject.type,
        <dynamic>[uri],
      );
      updated?.releasedBy(arena);
    });
  }

  static void putBooleanExtra(
    JObject intent,
    String key, {
    required bool value,
  }) {
    using((arena) {
      final keyValue = key.toJString()..releasedBy(arena);
      final updated = _intentPutExtraBool.callNullable(
        intent,
        JObject.type,
        <dynamic>[keyValue, value],
      );
      updated?.releasedBy(arena);
    });
  }

  static void putStringExtra(JObject intent, String key, String value) {
    using((arena) {
      final keyValue = key.toJString()..releasedBy(arena);
      final dataValue = value.toJString()..releasedBy(arena);
      final updated = _intentPutExtraString.callNullable(
        intent,
        JObject.type,
        <dynamic>[keyValue, dataValue],
      );
      updated?.releasedBy(arena);
    });
  }
}
