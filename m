Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXsbi-0001I5-4o
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 10:41:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aXsbf-0001Hg-G2
	for grub-devel@gnu.org; Mon, 22 Feb 2016 10:41:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aXsbZ-0004mt-It
	for grub-devel@gnu.org; Mon, 22 Feb 2016 10:41:03 -0500
Received: from mail-oi0-x22b.google.com ([2607:f8b0:4003:c06::22b]:32838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aXsbZ-0004mk-9G
	for grub-devel@gnu.org; Mon, 22 Feb 2016 10:40:57 -0500
Received: by mail-oi0-x22b.google.com with SMTP id j125so58081743oih.0
	for <grub-devel@gnu.org>; Mon, 22 Feb 2016 07:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=8LE9qOBxVcDIQu4Im1mcxpRyqVkuxReb5u3cLrS/SFM=;
	b=RUt0ay3hFRQO00zNZsJ8USXGw6eiHjPVk1FDiBuiMT1C8G4wGdEY3ZCAI6KzdExuwH
	Awd8Xc6dah2keyv7ti0vgzp5usQL0jmBbijUI7zDRqw8D/J64JII/rEzGSHf6+QjaS8P
	02Ryxxq3i7Nsdgv03cPK1QoRQZ53tvufjLydI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=8LE9qOBxVcDIQu4Im1mcxpRyqVkuxReb5u3cLrS/SFM=;
	b=dJN4vW10KG6c31TiURMg3rvmslxaRjgtIo15iufpTj/0Got4cZyoXyOXKZn04yvi5f
	N1JH8ecV+/+Y+Sou6L6koTd32Bn8YY0Vl2Pq24RDicMT03Cf6tof4orSkWlA36HlxSlI
	C58qIb+S5FnLhTPlx+z3EECjpEjbKZl9aJkDV3FxwZLgOnzmnE9/SXQHVxAE9UepRuDg
	wTP1idSbXEySPS+z6w0FypG7fKwhwqFPnSJLbUDxb56CtHKoAx0oLRqZaoqDfRAzF7i3
	yJcATpKpdAVwP/iiWt77Up1tNiKbwF2J2UAmfpkXMOzWvIlCYx/3+mNd1n1h+TgPkELA
	HIdQ==
X-Gm-Message-State: AG10YORDuGMY0rTJg8qUJ0yXw0moIdaRmzBwZul1nnrfVEh8bqcLxF+0GZadKztWx//0wOdPOWBDaVD2ALQ0L+vQ
MIME-Version: 1.0
X-Received: by 10.202.49.138 with SMTP id x132mr22784985oix.106.1456155656737; 
	Mon, 22 Feb 2016 07:40:56 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Mon, 22 Feb 2016 07:40:56 -0800 (PST)
In-Reply-To: <564498C6.40002@gmail.com>
References: <56448F4A.2090609@gmail.com> <1447334827.18450.73.camel@citrix.com>
	<564498C6.40002@gmail.com>
Date: Mon, 22 Feb 2016 23:40:56 +0800
Message-ID: <CADyBb7voqb=3WK8cvoC+=L9h=YOmBz3Mr5wN3+V6vnfLJ-KFXg@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH GRUB] Allow initrd concatenation on ARM64
From: Fu Wei <fu.wei@linaro.org>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22b
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Julien Grall <julien.grall@linaro.org>,
	Ian Campbell <ian.campbell@citrix.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Mon, 22 Feb 2016 15:41:04 -0000

Hi Vladimir,

Sorry for late response, I turned to work on other tasks and haven't
sent the test resulted to you.

Last weekend I got a email from Julien about a xen boot problem on
arm64, I just noticed that you have simplified the xen_boot.c to drop
xen_linux, xen_initrd and xen_xsm.

By this way, we still can boot xen on arm64 by loading modules in a
specific order, and simplified the xen boot code.  I guess that is also
a good way to make  a patch for updating boot entrance in grub.cfg.

Is this still OK to update grub.cfg by this way:
(1) in xen_boot.c
  grub_env_set ("grub_xen_boot", "y");
  grub_env_export ("grub_xen_boot");

(2)in util/grub.d/20_linux_xen.in

----
diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
index f532fb9..49aa709 100644
--- a/util/grub.d/20_linux_xen.in
+++ b/util/grub.d/20_linux_xen.in
@@ -120,16 +120,16 @@ linux_entry ()
         else
             xen_rm_opts=3D"no-real-mode edd=3Doff"
         fi
- multiboot ${rel_xen_dirname}/${xen_basename} placeholder ${xen_args}
\${xen_rm_opts}
+ ${multiboot_cmd} ${rel_xen_dirname}/${xen_basename} placeholder
${xen_args} \${xen_rm_opts}
  echo '$(echo "$lmessage" | grub_quote)'
- module ${rel_dirname}/${basename} placeholder
root=3D${linux_root_device_thisversion} ro ${args}
+ ${module_linux_cmd} ${rel_dirname}/${basename} placeholder
root=3D${linux_root_device_thisversion} ro ${args}
 EOF
   if test -n "${initrd}" ; then
     # TRANSLATORS: ramdisk isn't identifier. Should be translated.
     message=3D"$(gettext_printf "Loading initial ramdisk ...")"
     sed "s/^/$submenu_indentation/" << EOF
  echo '$(echo "$message" | grub_quote)'
- module --nounzip   ${rel_dirname}/${initrd}
+ ${module_initrd_cmd}  ${rel_dirname}/${initrd}
 EOF
   fi
   sed "s/^/$submenu_indentation/" << EOF
@@ -185,6 +185,16 @@ case "$machine" in
     *) GENKERNEL_ARCH=3D"$machine" ;;
 esac

+if [ "x$grub_xen_boot" !=3D xy ]; then
+ multiboot_cmd=3D"multiboot"
+ module_linux_cmd=3D"module"
+ module_initrd_cmd=3D"module --nounzip"
+else
+ multiboot_cmd=3D"xen_hypervisor"
+ module_linux_cmd=3D"xen_module"
+ module_initrd_cmd=3D"xen_module"
+fi
+
 # Extra indentation to add to menu entries in a submenu. We're not in a su=
bmenu
 # yet, so it's empty. In a submenu it will be equal to '\t' (one tab).
 submenu_indentation=3D""
----

(3)add xen_* aliases on x86,
----
diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
index c4d9689..b88d51b 100644
--- a/grub-core/loader/i386/xen.c
+++ b/grub-core/loader/i386/xen.c
@@ -696,10 +696,14 @@ GRUB_MOD_INIT (xen)
                                   0, N_("Load Linux."));
   cmd_multiboot =3D grub_register_command ("multiboot", grub_cmd_xen,
                                         0, N_("Load Linux."));
+  cmd_multiboot =3D grub_register_command ("xen_hypervisor", grub_cmd_xen,
+                                        0, N_("Load Linux."));
   cmd_initrd =3D grub_register_command ("initrd", grub_cmd_initrd,
                                      0, N_("Load initrd."));
   cmd_module =3D grub_register_command ("module", grub_cmd_module,
                                      0, N_("Load module."));
+  cmd_module =3D grub_register_command ("xen_module", grub_cmd_module,
+                                     0, N_("Load module."));
   my_mod =3D mod;
 }
----

Please correct me if I misunderstand something, thanks for your help,  :-)
and sorry for delay  :-(



On 12 November 2015 at 21:48, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 12.11.2015 14:27, Ian Campbell wrote:
>> On Thu, 2015-11-12 at 14:08 +0100, Vladimir '=CF=86-coder/phcoder' Serbi=
nenko
>> wrote:
>>> While on it also change "xen_linux" to "xen_kernel" to be vendor-neutra=
l
>>> Could someone test please? I only compile-tested it
>>
>> I was expecting this patch to include a change
>> to ./util/grub.d/20_linux_xen.in to update the naming there, but it look=
s
>> like that aspect of the original series isn't in tree yet?
>>
> We need to figure out what we should do on x86 wrt multiboot vs
> multiboot2 before adapting 20_linux_xen
>> BTW, you have a stray "linux" in the description of the (now) xen_kernel
>> command.
>>
> Fixed locally, thank you
>> Ian.
>>
>> .
>>
>
>



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

