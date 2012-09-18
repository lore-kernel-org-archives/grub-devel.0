Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TE2Xe-0004fL-I5
	for mharc-grub-devel@gnu.org; Tue, 18 Sep 2012 14:29:02 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub-devl-pma@catcity.dyndns.org>)
	id 1TE2XX-0004fA-OK
	for grub-devel@gnu.org; Tue, 18 Sep 2012 14:29:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub-devl-pma@catcity.dyndns.org>)
	id 1TE2XR-00034j-W8
	for grub-devel@gnu.org; Tue, 18 Sep 2012 14:28:55 -0400
Received: from woodbine.london.02.net ([87.194.255.145]:51911)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub-devl-pma@catcity.dyndns.org>)
	id 1TE2XR-000348-EZ
	for grub-devel@gnu.org; Tue, 18 Sep 2012 14:28:49 -0400
Received: from coldfusion.catcity.dyndns.org (87.194.150.96) by
	woodbine.london.02.net (8.5.140)
	id 4FED9DF102439839 for grub-devel@gnu.org;
	Tue, 18 Sep 2012 19:28:46 +0100
Received: from localhost (localhost [127.0.0.1])
	by coldfusion.catcity.dyndns.org (Postfix) with ESMTP id 0C0A68BC3E
	for <grub-devel@gnu.org>; Tue, 18 Sep 2012 19:28:46 +0100 (BST)
Received: from coldfusion.catcity.dyndns.org ([127.0.0.1])
	by localhost (coldfusion.catcity.dyndns.org [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 0mdPjUvDy4tv for <grub-devel@gnu.org>;
	Tue, 18 Sep 2012 19:28:45 +0100 (BST)
Received: from [192.168.0.4] (nebula.catcity.dyndns.org [192.168.0.4])
	by coldfusion.catcity.dyndns.org (Postfix) with ESMTPSA id B35ED8BC2B
	for <grub-devel@gnu.org>; Tue, 18 Sep 2012 19:28:45 +0100 (BST)
Message-ID: <5058BCD7.60109@catcity.dyndns.org>
Date: Tue, 18 Sep 2012 19:26:31 +0100
From: Pete Appleton <grub-devl-pma@catcity.dyndns.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:15.0) Gecko/20120910 Thunderbird/15.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Allow user to choose between path or fs-label instead
	of UUID
References: <505604DF.305@catcity.dyndns.org> <50560EFC.6080005@gmail.com>
	<50563BC8.3060004@catcity.dyndns.org> <505836C4.1040103@gmail.com>
In-Reply-To: <505836C4.1040103@gmail.com>
Content-Type: multipart/mixed; boundary="------------060009030408010408080305"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 87.194.255.145
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 Sep 2012 18:29:01 -0000

This is a multi-part message in MIME format.
--------------060009030408010408080305
Content-Type: multipart/alternative;
 boundary="------------090302060303090707000407"


--------------090302060303090707000407
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit


On 18/09/12 09:54, Vladimir '?-coder/phcoder' Serbinenko wrote:
> On 16.09.2012 22:51, Pete Appleton wrote:
>
>> On 16/09/12 18:40, Vladimir '?-coder/phcoder' Serbinenko wrote:
>>> On 16.09.2012 18:57, Pete Appleton wrote:
>>>
>>>> Hi all,
>>>>
>>>> The file attached is intended to allow a Linux user to easily specify
>>>> whether GRUB2 should use the traditional device path (/dev/sda1) or the
>>>> filesystem label instead of the default UUID scheme.  This functionality
>>>> is currently supported by GRUB2 itself but the peripheral files
>>>> (grub-mkconfig, 10-linux etc) don't directly support it, requiring the
>>>> user to edit the distribution-supplied files on their installation with
>>>> the potential for consequent upgrade conflicts.
>>>>
>>>> This patch adds support for a new environment variable
>>>> GRUB_DEVICE_IDENTIFICATION taking as value one of {uuid, label, path};
>>>> if not set or invalid then it defaults to uuid so that the current
>>>> semantics are respected.  If set to label then the 'search' clause and
>>>> root=XXX kernel parameter are written using file system label syntax as
>>>> opposed to the current single behaviour of device path if
>>>> GRUB_DISABLE_LINUX_UUID=true
>>> In this patch the same option has effect on both how device is passed to
>>> kernel and how it's identified internally. These 2 parts should be kept
>>> separate.
>> Update attached which splits the option into GRUB_DEVICE_IDENTIFICATION
>> (used by 10-linux for the root FS)
> This is Linux-specific then, so it has to contain "LINUX" in its name.
>
>> and GRUB_SEARCH_METHOD, used by
>> grub-mkconfig to generate the search clause.
>>
>> Pete Appleton
>>
>> linux_fslabel_support.patch
>>
>>
>> === modified file 'docs/grub.texi'
>> --- old/docs/grub.texi	2012-07-31 22:18:57 +0000
>> +++ new/docs/grub.texi	2012-09-16 20:45:58 +0000
>> @@ -1285,6 +1285,19 @@
>>   the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
>>   usually more reliable, but in some cases it may not be appropriate.  To
>>   disable the use of UUIDs, set this option to @samp{true}.
>> +@samp{GRUB_DEVICE_IDENTIFICATION} governs the scheme used instead of
>> +the UUID, either the file system label or the traditional device path
>> +
>> +@item GRUB_DEVICE_IDENTIFICATION
>> +Works in conjunction with GRUB_DISABLE_LINUX_UUID to determine how the root filesystem
>> +will be identified for the Linux kernel.  The default value is @samp{uuid}, which will use UUIDs.
>> +Other alternatives are @samp{label} to use the file system label, or @samp{path} to use
>> +the traditional device path (@samp{/dev/sda1})
>> +
>> +@item GRUB_SEARCH_METHOD
>> +Governs the method used to generate the search directive (as opposed to the Linux root filesysttem)
>> +using the same settings as @samp{GRUB_DEVICE_IDENTIFICATION}.  If unset or unrecognised
>> +then GRUB will default to searching by UUID
>>   
>>   @item GRUB_DISABLE_RECOVERY
>>   If this option is set to @samp{true}, disable the generation of recovery
>>
>> === modified file 'util/grub-mkconfig.in'
>> --- old/util/grub-mkconfig.in	2012-04-07 17:49:25 +0000
>> +++ new/util/grub-mkconfig.in	2012-09-16 20:42:56 +0000
>> @@ -131,10 +131,12 @@
>>   # Device containing our userland.  Typically used for root= parameter.
>>   GRUB_DEVICE="`${grub_probe} --target=device /`"
>>   GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid 2> /dev/null`" || true
>> +GRUB_DEVICE_LABEL="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_label 2> /dev/null`" || true
>>   
>>   # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
>>   GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
>>   GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT} --target=fs_uuid 2> /dev/null`" || true
>> +GRUB_DEVICE_BOOT_LABEL="`${grub_probe} --device ${GRUB_DEVICE_BOOT} --target=fs_label 2> /dev/null`" ||
>>
> "true" was lost.
> Also it doesn't seem that you use this variable anywhere.
>
>    
>>   # Filesystem for the device containing our userland.  Used for stuff like
>>   # choosing Hurd filesystem module.
>> @@ -170,13 +172,24 @@
>>   
>>   if [ "x${GRUB_ACTUAL_DEFAULT}" = "xsaved" ] ; then GRUB_ACTUAL_DEFAULT="`"${grub_editenv}" - list | sed -n '/^saved_entry=/ s,^saved_entry=,,p'`" ; fi
>>   
>> +# Default to UUID if GRUB_DEVICE_IDENTIFICATION is undefined or unrecognised
>> +if [ "x${GRUB_DEVICE_IDENTIFICATION}" = "x" ] ; then GRUB_DEVICE_IDENTIFICATION="uuid" ; fi
>> +if [ "${GRUB_DEVICE_IDENTIFICATION}" != "uuid" -a "${GRUB_DEVICE_IDENTIFICATION}" != "label" -a "${GRUB_DEVICE_IDENTIFICATION}" != "path" ] ; then
>> +    GRUB_DEVICE_IDENTIFICATION="uuid"
>> +fi
>> +if [ "x${GRUB_SEARCH_METHOD}" = "x" ] ; then GRUB_SEARCH_METHOD="uuid" ; fi
>> +if [ "${GRUB_SEARCH_METHOD}" != "uuid" -a "${GRUB_SEARCH_METHOD}" != "label" -a "${GRUB_SEARCH_METHOD}" != "path" ] ; then
>> +    GRUB_SEARCH_METHOD="uuid"
>> +fi
>>   
> case ... esac would be much more appropriate in this case.
>
>>   # These are defined in this script, export them here so that user can
>>   # override them.
>>   export GRUB_DEVICE \
>>     GRUB_DEVICE_UUID \
>> +  GRUB_DEVICE_LABEL \
>>     GRUB_DEVICE_BOOT \
>>     GRUB_DEVICE_BOOT_UUID \
>> +  GRUB_DEVICE_BOOT_LABEL \
>>     GRUB_FS \
>>     GRUB_FONT \
>>     GRUB_PRELOAD_MODULES \
>> @@ -216,7 +229,9 @@
>>     GRUB_INIT_TUNE \
>>     GRUB_SAVEDEFAULT \
>>     GRUB_ENABLE_CRYPTODISK \
>> -  GRUB_BADRAM
>> +  GRUB_BADRAM \
>> +  GRUB_DEVICE_IDENTIFICATION \
>> +  GRUB_SEARCH_METHOD
>>   
>>   if test "x${grub_cfg}" != "x"; then
>>     rm -f "${grub_cfg}.new"
>>
>> === modified file 'util/grub-mkconfig_lib.in'
>> --- old/util/grub-mkconfig_lib.in	2012-07-22 18:02:17 +0000
>> +++ new/util/grub-mkconfig_lib.in	2012-09-16 20:43:31 +0000
>> @@ -146,22 +146,30 @@
>>         done
>>     fi
>>   
>> -  # If there's a filesystem UUID that GRUB is capable of identifying, use it;
>> +  # If there's a filesystem UUID or label that GRUB is capable of identifying, use it according to GRUB_SEARCH_METHOD
>>     # otherwise set root as per value in device.map.
>>     fs_hint="`"${grub_probe}" --device "${device}" --target=compatibility_hint`"
>>     if [ "x$fs_hint" != x ]; then
>>       echo "set root='$fs_hint'"
>>     fi
>> -  if fs_uuid="`"${grub_probe}" --device "${device}" --target=fs_uuid 2> /dev/null`" ; then
>> +  if [ "x${GRUB_SEARCH_METHOD}" = "xlabel" ] && fs_label="`"${grub_probe}" --device "${device}" --target=fs_label 2> /dev/null`" ; then
>>       hints="`"${grub_probe}" --device "${device}" --target=hints_string 2> /dev/null`" || hints=
>>       echo "if [ x\$feature_platform_search_hint = xy ]; then"
>> -    echo "  search --no-floppy --fs-uuid --set=root ${hints} ${fs_uuid}"
>> +    echo "  search --no-floppy --label --set=root ${hints} ${fs_label}"
>>       echo "else"
>> -    echo "  search --no-floppy --fs-uuid --set=root ${fs_uuid}"
>> +    echo "  search --no-floppy --label --set=root ${fs_label}"
>>       echo "fi"
>> +  else
>> +    if fs_uuid="`"${grub_probe}" --device "${device}" --target=fs_uuid 2> /dev/null`" ; then
>> +      hints="`"${grub_probe}" --device "${device}" --target=hints_string 2> /dev/null`" || hints=
>> +      echo "if [ x\$feature_platform_search_hint = xy ]; then"
>> +      echo "  search --no-floppy --fs-uuid --set=root ${hints} ${fs_uuid}"
>> +      echo "else"
>> +      echo "  search --no-floppy --fs-uuid --set=root ${fs_uuid}"
>> +      echo "fi"
>> +    fi
>>     fi
>>   }
>> -
>>   grub_get_device_id ()
>>   {
>>     device="$1"
>>
>> === modified file 'util/grub.d/10_linux.in'
>> --- old/util/grub.d/10_linux.in	2012-07-22 18:02:17 +0000
>> +++ new/util/grub.d/10_linux.in	2012-09-16 16:21:41 +0000
>> @@ -43,13 +43,27 @@
>>     ;;
>>   esac
>>   
>> -if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
>> -    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
>> -    || uses_abstraction "${GRUB_DEVICE}" lvm; then
>> -  LINUX_ROOT_DEVICE=${GRUB_DEVICE}
>> -else
>> -  LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
>> -fi
>> +case x"$GRUB_DEVICE_IDENTIFICATION" in
>> +    xpath)
>> +        LINUX_ROOT_DEVICE=${GRUB_DEVICE}
>> +        ;;
>> +    xlabel)
>> +        if [ "x${GRUB_DEVICE_LABEL}" = "x" ] \
>> +            || ! test -e "/dev/disk/by-label/${GRUB_DEVICE_LABEL}" \
>> +            || uses_abstraction "${GRUB_DEVICE}" lvm; then
>> +            LINUX_ROOT_DEVICE=${GRUB_DEVICE}
>> +        else
>> +            LINUX_ROOT_DEVICE=LABEL=\"${GRUB_DEVICE_LABEL}\"
>> +        fi;;
>> +    *)
>> +        if [ "x{GRUB_DEVICE_UUID}" = "x" ] \
>> +            || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
>> +            || uses_abstraction "${GRUB_DEVICE}" lvm; then
>> +            LINUX_ROOT_DEVICE=${GRUB_DEVICE}
>> +        else
>> +            LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
>> +        fi;;
>> +esac
>>   
>>   GRUBFS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2>/dev/null || true`"
>>   
>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

Attached version addresses these issues:

     GRUB_DEVICE_IDENTIFICATION renamed to LINUX_DEVICE_IDENTIFICATION
     GRUB_DEVICE_LABEL renamed to LINUX_DEVICE_LABEL as also Linux specific
     GRUB_DEVICE_BOOT_LABEL removed completely as unused (was added 
purely for symmetry)
     if statements replaced by case

Pete Appleton


--------------090302060303090707000407
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta content="text/html; charset=ISO-8859-1"
      http-equiv="Content-Type">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    <br>
    <div class="moz-cite-prefix">On 18/09/12 09:54, Vladimir
      '&#966;-coder/phcoder' Serbinenko wrote:<br>
    </div>
    <blockquote cite="mid:505836C4.1040103@gmail.com" type="cite">
      <pre wrap="">On 16.09.2012 22:51, Pete Appleton wrote:

</pre>
      <blockquote type="cite">
        <pre wrap="">
On 16/09/12 18:40, Vladimir '&#966;-coder/phcoder' Serbinenko wrote:
</pre>
        <blockquote type="cite">
          <pre wrap="">On 16.09.2012 18:57, Pete Appleton wrote:

</pre>
          <blockquote type="cite">
            <pre wrap="">Hi all,

The file attached is intended to allow a Linux user to easily specify
whether GRUB2 should use the traditional device path (/dev/sda1) or the
filesystem label instead of the default UUID scheme.  This functionality
is currently supported by GRUB2 itself but the peripheral files
(grub-mkconfig, 10-linux etc) don't directly support it, requiring the
user to edit the distribution-supplied files on their installation with
the potential for consequent upgrade conflicts.

This patch adds support for a new environment variable
GRUB_DEVICE_IDENTIFICATION taking as value one of {uuid, label, path};
if not set or invalid then it defaults to uuid so that the current
semantics are respected.  If set to label then the 'search' clause and
root=XXX kernel parameter are written using file system label syntax as
opposed to the current single behaviour of device path if
GRUB_DISABLE_LINUX_UUID=true
</pre>
          </blockquote>
          <pre wrap="">
In this patch the same option has effect on both how device is passed to
kernel and how it's identified internally. These 2 parts should be kept
separate.
</pre>
        </blockquote>
        <pre wrap="">
Update attached which splits the option into GRUB_DEVICE_IDENTIFICATION
(used by 10-linux for the root FS)
</pre>
      </blockquote>
      <pre wrap="">
This is Linux-specific then, so it has to contain "LINUX" in its name.

</pre>
      <blockquote type="cite">
        <pre wrap="">and GRUB_SEARCH_METHOD, used by
grub-mkconfig to generate the search clause.

Pete Appleton

linux_fslabel_support.patch


=== modified file 'docs/grub.texi'
--- old/docs/grub.texi	2012-07-31 22:18:57 +0000
+++ new/docs/grub.texi	2012-09-16 20:45:58 +0000
@@ -1285,6 +1285,19 @@
 the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
 usually more reliable, but in some cases it may not be appropriate.  To
 disable the use of UUIDs, set this option to @samp{true}.
+@samp{GRUB_DEVICE_IDENTIFICATION} governs the scheme used instead of
+the UUID, either the file system label or the traditional device path
+
+@item GRUB_DEVICE_IDENTIFICATION
+Works in conjunction with GRUB_DISABLE_LINUX_UUID to determine how the root filesystem
+will be identified for the Linux kernel.  The default value is @samp{uuid}, which will use UUIDs. 
+Other alternatives are @samp{label} to use the file system label, or @samp{path} to use
+the traditional device path (@samp{/dev/sda1})
+
+@item GRUB_SEARCH_METHOD
+Governs the method used to generate the search directive (as opposed to the Linux root filesysttem)
+using the same settings as @samp{GRUB_DEVICE_IDENTIFICATION}.  If unset or unrecognised
+then GRUB will default to searching by UUID
 
 @item GRUB_DISABLE_RECOVERY
 If this option is set to @samp{true}, disable the generation of recovery

=== modified file 'util/grub-mkconfig.in'
--- old/util/grub-mkconfig.in	2012-04-07 17:49:25 +0000
+++ new/util/grub-mkconfig.in	2012-09-16 20:42:56 +0000
@@ -131,10 +131,12 @@
 # Device containing our userland.  Typically used for root= parameter.
 GRUB_DEVICE="`${grub_probe} --target=device /`"
 GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid 2&gt; /dev/null`" || true
+GRUB_DEVICE_LABEL="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_label 2&gt; /dev/null`" || true
 
 # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
 GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
 GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT} --target=fs_uuid 2&gt; /dev/null`" || true
+GRUB_DEVICE_BOOT_LABEL="`${grub_probe} --device ${GRUB_DEVICE_BOOT} --target=fs_label 2&gt; /dev/null`" || 

</pre>
      </blockquote>
      <pre wrap="">
"true" was lost.
Also it doesn't seem that you use this variable anywhere.

  
</pre>
      <blockquote type="cite">
        <pre wrap=""> # Filesystem for the device containing our userland.  Used for stuff like
 # choosing Hurd filesystem module.
@@ -170,13 +172,24 @@
 
 if [ "x${GRUB_ACTUAL_DEFAULT}" = "xsaved" ] ; then GRUB_ACTUAL_DEFAULT="`"${grub_editenv}" - list | sed -n '/^saved_entry=/ s,^saved_entry=,,p'`" ; fi
 
+# Default to UUID if GRUB_DEVICE_IDENTIFICATION is undefined or unrecognised
+if [ "x${GRUB_DEVICE_IDENTIFICATION}" = "x" ] ; then GRUB_DEVICE_IDENTIFICATION="uuid" ; fi
+if [ "${GRUB_DEVICE_IDENTIFICATION}" != "uuid" -a "${GRUB_DEVICE_IDENTIFICATION}" != "label" -a "${GRUB_DEVICE_IDENTIFICATION}" != "path" ] ; then
+    GRUB_DEVICE_IDENTIFICATION="uuid"
+fi
+if [ "x${GRUB_SEARCH_METHOD}" = "x" ] ; then GRUB_SEARCH_METHOD="uuid" ; fi
+if [ "${GRUB_SEARCH_METHOD}" != "uuid" -a "${GRUB_SEARCH_METHOD}" != "label" -a "${GRUB_SEARCH_METHOD}" != "path" ] ; then
+    GRUB_SEARCH_METHOD="uuid"
+fi
 
</pre>
      </blockquote>
      <pre wrap="">
case ... esac would be much more appropriate in this case.

</pre>
      <blockquote type="cite">
        <pre wrap=""> # These are defined in this script, export them here so that user can
 # override them.
 export GRUB_DEVICE \
   GRUB_DEVICE_UUID \
+  GRUB_DEVICE_LABEL \
   GRUB_DEVICE_BOOT \
   GRUB_DEVICE_BOOT_UUID \
+  GRUB_DEVICE_BOOT_LABEL \
   GRUB_FS \
   GRUB_FONT \
   GRUB_PRELOAD_MODULES \
@@ -216,7 +229,9 @@
   GRUB_INIT_TUNE \
   GRUB_SAVEDEFAULT \
   GRUB_ENABLE_CRYPTODISK \
-  GRUB_BADRAM
+  GRUB_BADRAM \
+  GRUB_DEVICE_IDENTIFICATION \
+  GRUB_SEARCH_METHOD
 
 if test "x${grub_cfg}" != "x"; then
   rm -f "${grub_cfg}.new<a class="moz-txt-link-rfc2396E" href="mailto:===modifiedfile'util/grub-mkconfig_lib.in'---old/util/grub-mkconfig_lib.in2012-07-2218:02:17+0000+++new/util/grub-mkconfig_lib.in2012-09-1620:43:31+0000@@-146,22+146,30@@donefi-#Ifthere'safilesystemUUIDthatGRUBiscapableofidentifying,useit;+#Ifthere'safilesystemUUIDorlabelthatGRUBiscapableofidentifying,useitaccordingtoGRUB_SEARCH_METHOD#otherwisesetrootaspervalueindevice.map.fs_hint=">"

=== modified file 'util/grub-mkconfig_lib.in'
--- old/util/grub-mkconfig_lib.in	2012-07-22 18:02:17 +0000
+++ new/util/grub-mkconfig_lib.in	2012-09-16 20:43:31 +0000
@@ -146,22 +146,30 @@
       done
   fi
 
-  # If there's a filesystem UUID that GRUB is capable of identifying, use it;
+  # If there's a filesystem UUID or label that GRUB is capable of identifying, use it according to GRUB_SEARCH_METHOD
   # otherwise set root as per value in device.map.
   fs_hint="</a>`"${grub_probe}" --device "${device}" --target=compatibility_hint`"
   if [ "x$fs_hint" != x ]; then
     echo "set root='$fs_hint'"
   fi
-  if fs_uuid="`"${grub_probe}" --device "${device}" --target=fs_uuid 2&gt; /dev/null`" ; then
+  if [ "x${GRUB_SEARCH_METHOD}" = "xlabel" ] &amp;&amp; fs_label="`"${grub_probe}" --device "${device}" --target=fs_label 2&gt; /dev/null`" ; then
     hints="`"${grub_probe}" --device "${device}" --target=hints_string 2&gt; /dev/null`" || hints=
     echo "if [ x\$feature_platform_search_hint = xy ]; then"
-    echo "  search --no-floppy --fs-uuid --set=root ${hints} ${fs_uuid}"
+    echo "  search --no-floppy --label --set=root ${hints} ${fs_label}"
     echo "else"
-    echo "  search --no-floppy --fs-uuid --set=root ${fs_uuid}"
+    echo "  search --no-floppy --label --set=root ${fs_label}"
     echo "fi"
+  else
+    if fs_uuid="`"${grub_probe}" --device "${device}" --target=fs_uuid 2&gt; /dev/null`" ; then
+      hints="`"${grub_probe}" --device "${device}" --target=hints_string 2&gt; /dev/null`" || hints=
+      echo "if [ x\$feature_platform_search_hint = xy ]; then"
+      echo "  search --no-floppy --fs-uuid --set=root ${hints} ${fs_uuid}"
+      echo "else"
+      echo "  search --no-floppy --fs-uuid --set=root ${fs_uuid}"
+      echo "fi"
+    fi
   fi
 }
-
 grub_get_device_id ()
 {
   device="$1"

=== modified file 'util/grub.d/10_linux.in'
--- old/util/grub.d/10_linux.in	2012-07-22 18:02:17 +0000
+++ new/util/grub.d/10_linux.in	2012-09-16 16:21:41 +0000
@@ -43,13 +43,27 @@
   ;;
 esac
 
-if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
-    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
-    || uses_abstraction "${GRUB_DEVICE}" lvm; then
-  LINUX_ROOT_DEVICE=${GRUB_DEVICE}
-else
-  LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
-fi
+case x"$GRUB_DEVICE_IDENTIFICATION" in
+    xpath)
+        LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+        ;;
+    xlabel)
+        if [ "x${GRUB_DEVICE_LABEL}" = "x" ] \
+            || ! test -e "/dev/disk/by-label/${GRUB_DEVICE_LABEL}" \
+            || uses_abstraction "${GRUB_DEVICE}" lvm; then
+            LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+        else
+            LINUX_ROOT_DEVICE=LABEL=\"${GRUB_DEVICE_LABEL}\"
+        fi;;
+    *)
+        if [ "x{GRUB_DEVICE_UUID}" = "x" ] \
+            || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
+            || uses_abstraction "${GRUB_DEVICE}" lvm; then
+            LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+        else
+            LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
+        fi;;      
+esac
 
 GRUBFS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2&gt;/dev/null || true`"
 




_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
      </blockquote>
      <pre wrap="">


</pre>
      <br>
      <fieldset class="mimeAttachmentHeader"></fieldset>
      <br>
      <pre wrap="">_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <br>
    Attached version addresses these issues:<br>
    <br>
    &nbsp;&nbsp;&nbsp; GRUB_DEVICE_IDENTIFICATION renamed to
    LINUX_DEVICE_IDENTIFICATION<br>
    &nbsp;&nbsp;&nbsp; GRUB_DEVICE_LABEL renamed to LINUX_DEVICE_LABEL as also Linux
    specific<br>
    &nbsp;&nbsp;&nbsp; GRUB_DEVICE_BOOT_LABEL removed completely as unused (was added
    purely for symmetry)<br>
    &nbsp;&nbsp;&nbsp; if statements replaced by case<br>
    <br>
    Pete Appleton<br>
    <br>
  </body>
</html>

--------------090302060303090707000407--

--------------060009030408010408080305
Content-Type: text/x-patch;
 name="linux_fslabel_support.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
 filename="linux_fslabel_support.patch"

=== modified file 'docs/grub.texi'
--- old/docs/grub.texi	2012-07-31 22:18:57 +0000
+++ new/docs/grub.texi	2012-09-18 18:16:25 +0000
@@ -1285,6 +1285,19 @@
 the Linux kernel, using a @samp{root=UUID=...} kernel parameter.  This is
 usually more reliable, but in some cases it may not be appropriate.  To
 disable the use of UUIDs, set this option to @samp{true}.
+@samp{LINUX_DEVICE_IDENTIFICATION} governs the scheme used instead of
+the UUID, either the file system label or the traditional device path
+
+@item LINUX_DEVICE_IDENTIFICATION
+Works in conjunction with GRUB_DISABLE_LINUX_UUID to determine how the root filesystem
+will be identified for the Linux kernel.  The default value is @samp{uuid}, which will use UUIDs. 
+Other alternatives are @samp{label} to use the file system label, or @samp{path} to use
+the traditional device path (@samp{/dev/sda1})
+
+@item GRUB_SEARCH_METHOD
+Governs the method used to generate the search directive (as opposed to the Linux root filesysttem)
+using the same settings as @samp{LINUX_DEVICE_IDENTIFICATION}.  If unset or unrecognised
+then GRUB will default to searching by UUID
 
 @item GRUB_DISABLE_RECOVERY
 If this option is set to @samp{true}, disable the generation of recovery

=== modified file 'util/grub-mkconfig.in'
--- old/util/grub-mkconfig.in	2012-04-07 17:49:25 +0000
+++ new/util/grub-mkconfig.in	2012-09-18 18:13:12 +0000
@@ -131,6 +131,7 @@
 # Device containing our userland.  Typically used for root= parameter.
 GRUB_DEVICE="`${grub_probe} --target=device /`"
 GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid 2> /dev/null`" || true
+LINUX_DEVICE_LABEL="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_label 2> /dev/null`" || true
 
 # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
 GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
@@ -170,11 +171,19 @@
 
 if [ "x${GRUB_ACTUAL_DEFAULT}" = "xsaved" ] ; then GRUB_ACTUAL_DEFAULT="`"${grub_editenv}" - list | sed -n '/^saved_entry=/ s,^saved_entry=,,p'`" ; fi
 
+# Default to UUID if LINUX_DEVICE_IDENTIFICATION is undefined or unrecognised
+case "x${LINUX_DEVICE_IDENTIFICATION}" in
+    xuuid) ;;
+    xlabel) ;;
+    xpath)) ;;
+    *) LINUX_DEVICE_IDENTIFCATION = uuid ;;
+esac
 
 # These are defined in this script, export them here so that user can
 # override them.
 export GRUB_DEVICE \
   GRUB_DEVICE_UUID \
+  LINUX_DEVICE_LABEL \
   GRUB_DEVICE_BOOT \
   GRUB_DEVICE_BOOT_UUID \
   GRUB_FS \
@@ -216,7 +225,9 @@
   GRUB_INIT_TUNE \
   GRUB_SAVEDEFAULT \
   GRUB_ENABLE_CRYPTODISK \
-  GRUB_BADRAM
+  GRUB_BADRAM \
+  LINUX_DEVICE_IDENTIFICATION \
+  GRUB_SEARCH_METHOD
 
 if test "x${grub_cfg}" != "x"; then
   rm -f "${grub_cfg}.new"

=== modified file 'util/grub-mkconfig_lib.in'
--- old/util/grub-mkconfig_lib.in	2012-07-22 18:02:17 +0000
+++ new/util/grub-mkconfig_lib.in	2012-09-18 18:15:21 +0000
@@ -146,22 +146,30 @@
       done
   fi
 
-  # If there's a filesystem UUID that GRUB is capable of identifying, use it;
+  # If there's a filesystem UUID or label that GRUB is capable of identifying, use it according to GRUB_SEARCH_METHOD
   # otherwise set root as per value in device.map.
   fs_hint="`"${grub_probe}" --device "${device}" --target=compatibility_hint`"
   if [ "x$fs_hint" != x ]; then
     echo "set root='$fs_hint'"
   fi
-  if fs_uuid="`"${grub_probe}" --device "${device}" --target=fs_uuid 2> /dev/null`" ; then
+  if [ "x${GRUB_SEARCH_METHOD}" = "xlabel" ] && fs_label="`"${grub_probe}" --device "${device}" --target=fs_label 2> /dev/null`" ; then
     hints="`"${grub_probe}" --device "${device}" --target=hints_string 2> /dev/null`" || hints=
     echo "if [ x\$feature_platform_search_hint = xy ]; then"
-    echo "  search --no-floppy --fs-uuid --set=root ${hints} ${fs_uuid}"
+    echo "  search --no-floppy --label --set=root ${hints} ${fs_label}"
     echo "else"
-    echo "  search --no-floppy --fs-uuid --set=root ${fs_uuid}"
+    echo "  search --no-floppy --label --set=root ${fs_label}"
     echo "fi"
+  else
+    if fs_uuid="`"${grub_probe}" --device "${device}" --target=fs_uuid 2> /dev/null`" ; then
+      hints="`"${grub_probe}" --device "${device}" --target=hints_string 2> /dev/null`" || hints=
+      echo "if [ x\$feature_platform_search_hint = xy ]; then"
+      echo "  search --no-floppy --fs-uuid --set=root ${hints} ${fs_uuid}"
+      echo "else"
+      echo "  search --no-floppy --fs-uuid --set=root ${fs_uuid}"
+      echo "fi"
+    fi
   fi
 }
-
 grub_get_device_id ()
 {
   device="$1"

=== modified file 'util/grub.d/10_linux.in'
--- old/util/grub.d/10_linux.in	2012-07-22 18:02:17 +0000
+++ new/util/grub.d/10_linux.in	2012-09-18 18:14:58 +0000
@@ -43,13 +43,27 @@
   ;;
 esac
 
-if [ "x${GRUB_DEVICE_UUID}" = "x" ] || [ "x${GRUB_DISABLE_LINUX_UUID}" = "xtrue" ] \
-    || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
-    || uses_abstraction "${GRUB_DEVICE}" lvm; then
-  LINUX_ROOT_DEVICE=${GRUB_DEVICE}
-else
-  LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
-fi
+case x"$LINUX_DEVICE_IDENTIFICATION" in
+    xpath)
+        LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+        ;;
+    xlabel)
+        if [ "x${LINUX_DEVICE_LABEL}" = "x" ] \
+            || ! test -e "/dev/disk/by-label/${GRUB_DEVICE_LABEL}" \
+            || uses_abstraction "${GRUB_DEVICE}" lvm; then
+            LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+        else
+            LINUX_ROOT_DEVICE=LABEL=\"${LINUX_DEVICE_LABEL}\"
+        fi;;
+    *)
+        if [ "x{GRUB_DEVICE_UUID}" = "x" ] \
+            || ! test -e "/dev/disk/by-uuid/${GRUB_DEVICE_UUID}" \
+            || uses_abstraction "${GRUB_DEVICE}" lvm; then
+            LINUX_ROOT_DEVICE=${GRUB_DEVICE}
+        else
+            LINUX_ROOT_DEVICE=UUID=${GRUB_DEVICE_UUID}
+        fi;;      
+esac
 
 GRUBFS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2>/dev/null || true`"
 


--------------060009030408010408080305--

