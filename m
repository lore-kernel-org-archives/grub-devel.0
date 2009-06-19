Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHgQb-0001tG-RQ
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 11:54:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHgQa-0001sr-Li
	for grub-devel@gnu.org; Fri, 19 Jun 2009 11:54:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHgQW-0001qv-QC
	for grub-devel@gnu.org; Fri, 19 Jun 2009 11:54:56 -0400
Received: from [199.232.76.173] (port=44389 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHgQW-0001qe-J0
	for grub-devel@gnu.org; Fri, 19 Jun 2009 11:54:52 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:42766)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHgQV-0000PD-Pb
	for grub-devel@gnu.org; Fri, 19 Jun 2009 11:54:52 -0400
Received: by bwz12 with SMTP id 12so401450bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 08:54:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=GWdmZw1zoA2Dk7nJJ1TIeBbmqY5rWvGaFcoSh8mq/Ns=;
	b=P4UW4lTiQS7WRJROC3EBAOoQtvg05qVREkpvu2jVvM7dipLRLmUkVac1d6IQHppTPH
	Nr9WgKU33s0UfA7CsJFfpS+RAYm6bFywn9jXdgaou/JPujOUeuW5xQTM9EJdieFeqLp6
	KnUV6GeskYTuCLk/ZGMkEA6MFvUWU6da/ao0c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=VGjNz1HKk60aSq1F7c8+65Di8Tsfr9+rkggGW360aFPNe+01gDPOzJlLD9tsTquojf
	FvaJpeLY2pq0e10idqfPRYZ82EO5ffoXjUq7E6hAz5gmODh+z1856M9LxsBtYeH7Hsyd
	2KSJUD940dOdsJ1RQ0CGZAo13OQmpAjcMw/EA=
MIME-Version: 1.0
Received: by 10.204.102.14 with SMTP id e14mr2681558bko.183.1245426890584; 
	Fri, 19 Jun 2009 08:54:50 -0700 (PDT)
In-Reply-To: <1245424852.3431.30.camel@mj>
References: <d7ead6de0906190758l35021d68v6843251a42f1e0d2@mail.gmail.com>
	<1245424852.3431.30.camel@mj>
Date: Fri, 19 Jun 2009 17:54:50 +0200
Message-ID: <d7ead6de0906190854p318610s969e23f4f63d1400@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00163662e5c668343a046cb58b08
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix SigSegV and hang with grub-emu-usb
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Jun 2009 15:54:56 -0000

--00163662e5c668343a046cb58b08
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, Jun 19, 2009 at 5:20 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Fri, 2009-06-19 at 16:58 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > Hello when testing grub-emu with USB support I stumbled across  several
> problems
> > 1) compile time warning of undefined grub_usb_libinit
> > 2) When launched under normal user it crashed
> > 3) When launched as superuser it hanged on ls
> > Here is the fix. Formatting omitted for readability
>
> It's not clear which changes are responsible for fixing which problems.
> Please post separate patches if you want a meaningful review.
>
I thought it was clear. Here is an explanation hunk by hunk:
diff --git a/disk/scsi.c b/disk/scsi.c
index 046dcb8..312d58a 100644
--- a/disk/scsi.c
+++ b/disk/scsi.c
@@ -246,8 +246,9 @@ grub_scsi_open (const char *name, grub_disk_t disk)

   for (p = grub_scsi_dev_list; p; p = p->next)
     {
-      if (! p->open (name, scsi))
-    {
+      if (p->open (name, scsi))
+    continue;
+
       disk->id = (unsigned long) "scsi"; /* XXX */
       disk->data = scsi;
       scsi->dev = p;

This is purely stilistic to avoid unnecessarily long if

@@ -266,7 +267,7 @@ grub_scsi_open (const char *name, grub_disk_t disk)
         {
           grub_free (scsi);
           grub_dprintf ("scsi", "inquiry failed\n");
-          return grub_errno;
+      return err;
         }

       grub_dprintf ("scsi", "inquiry: devtype=0x%02x removable=%d\n",
Error wasn't propagated which caused double closing which resulted in
sigsegv. With another hunk (adding grub-error) this hunk wouldn't be
necessary but I consider construction
err = ....;
if (err)
  return err;
more logical than
err = ....;
if (err)
  return grub_errno;

@@ -306,7 +307,6 @@ grub_scsi_open (const char *name, grub_disk_t disk)

       return GRUB_ERR_NONE;
     }
-    }

   grub_free (scsi);
 Counterpart of first hunk
diff --git a/disk/usbms.c b/disk/usbms.c
index 3c7ebaf..f67f918 100644
--- a/disk/usbms.c
+++ b/disk/usbms.c
@@ -226,7 +226,7 @@ grub_usbms_transfer (struct grub_scsi *scsi, grub_size_t
cmdsize, char *cmd,

  retry:
   if (retrycnt == 0)
-    return err;
+    return grub_error (GRUB_ERR_IO, "USB Mass Storage stalled");

   /* Setup the request.  */
   grub_memset (&cbw, 0, sizeof (cbw));

when retry numbers failed returned error was ERR_NONE even if nothing was
read
@@ -246,6 +246,7 @@ grub_usbms_transfer (struct grub_scsi *scsi, grub_size_t
cmdsize, char *cmd,
       if (err == GRUB_USB_ERR_STALL)
     {
       grub_usb_clear_halt (dev->dev, dev->out->endp_addr);
+      retrycnt--;
       goto retry;
     }
       return grub_error (GRUB_ERR_IO, "USB Mass Storage request failed");;
retrycnt wasn't decreased which caused grub2 to retry infinitely hence a
hang.
diff --git a/include/grub/usb.h b/include/grub/usb.h
index 8dd3b6e..d6d9a3e 100644
--- a/include/grub/usb.h
+++ b/include/grub/usb.h
@@ -204,4 +204,9 @@ grub_usb_get_config_interface (struct
grub_usb_desc_config *config)
   return interf;
 }

+#ifdef GRUB_UTIL
+grub_err_t grub_libusb_init (void);
+grub_err_t grub_libusb_fini (void);
+#endif
+
 #endif /* GRUB_USB_H */
diff --git a/util/grub-emu.c b/util/grub-emu.c
index c133dbe..2621d18 100644
--- a/util/grub-emu.c
+++ b/util/grub-emu.c
@@ -39,6 +39,10 @@

 #include <grub_emu_init.h>

+#if HAVE_USB_H
+#include <grub/usb.h>
+#endif
+
 /* Used for going back to the main function.  */
 jmp_buf main_env;

@@ -223,6 +227,10 @@ main (int argc, char *argv[])
   if (setjmp (main_env) == 0)
     grub_main ();

+#if HAVE_USB_H
+  grub_libusb_fini ();
+#endif
+
   grub_fini_all ();

   grub_machine_fini ();
Previous hunks just fixed warnings
diff --git a/util/usb.c b/util/usb.c
index e1d8c71..4ca1c10 100644
--- a/util/usb.c
+++ b/util/usb.c
@@ -51,6 +51,7 @@ grub_libusb_devices (void)
       for (usbdev = bus->devices; usbdev; usbdev = usbdev->next)
     {
       struct usb_device_descriptor *desc = &usbdev->descriptor;
+      grub_err_t err;

       if (! desc->bcdUSB)
         continue;
@@ -62,7 +63,9 @@ grub_libusb_devices (void)
       dev->data = usbdev;

       /* Fill in all descriptors.  */
-      grub_usb_device_initialize (dev);
+      err = grub_usb_device_initialize (dev);
+      if (err)
+        continue;

       /* Register the device.  */
       grub_usb_devs[last++] = dev;
When device couldn'r be initialized (e.g. because of privilege problem) it
was still added to list. Subsequent access created sigsegv

>
> Regarding the compile warning fix, I would try to make
> grub_libusb_init() and grub_libusb_fini() appear in grub_emu_init.h
> rather than declare them elsewhere.
>
I was inspired by previous example of disk subsystems:
#ifdef GRUB_UTIL
void grub_raid_init (void);
void grub_raid_fini (void);
void grub_lvm_init (void);
void grub_lvm_fini (void);
#endif
file: include/grub/disk.h

>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--00163662e5c668343a046cb58b08
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 5:20 PM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im">On Fri, 2009-06-19 at 16:58 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
&gt; Hello when testing grub-emu with USB support I stumbled across =A0seve=
ral problems<br>
&gt; 1) compile time warning of undefined grub_usb_libinit<br>
&gt; 2) When launched under normal user it crashed<br>
&gt; 3) When launched as superuser it hanged on ls<br>
&gt; Here is the fix. Formatting omitted for readability<br>
<br>
</div>It&#39;s not clear which changes are responsible for fixing which pro=
blems.<br>
Please post separate patches if you want a meaningful review.<br>
</blockquote><div>I thought it was clear. Here is an explanation hunk by hu=
nk:<br>diff --git a/disk/scsi.c b/disk/scsi.c<br>index 046dcb8..312d58a 100=
644<br>--- a/disk/scsi.c<br>+++ b/disk/scsi.c<br>@@ -246,8 +246,9 @@ grub_s=
csi_open (const char *name, grub_disk_t disk)<br>
=A0<br>=A0=A0 for (p =3D grub_scsi_dev_list; p; p =3D p-&gt;next)<br>=A0=A0=
=A0=A0 {<br>-=A0=A0=A0=A0=A0 if (! p-&gt;open (name, scsi))<br>-=A0=A0 =A0{=
<br>+=A0=A0=A0=A0=A0 if (p-&gt;open (name, scsi))<br>+=A0=A0 =A0continue;<b=
r>+<br>=A0=A0=A0 =A0=A0 disk-&gt;id =3D (unsigned long) &quot;scsi&quot;; /=
* XXX */<br>
=A0=A0=A0 =A0=A0 disk-&gt;data =3D scsi;<br>=A0=A0=A0 =A0=A0 scsi-&gt;dev =
=3D p;<br><br>This is purely stilistic to avoid unnecessarily long if<br><b=
r>@@ -266,7 +267,7 @@ grub_scsi_open (const char *name, grub_disk_t disk)<b=
r>=A0=A0=A0 =A0=A0=A0=A0 {<br>=A0=A0=A0 =A0=A0=A0=A0=A0=A0 grub_free (scsi)=
;<br>
=A0=A0=A0 =A0=A0=A0=A0=A0=A0 grub_dprintf (&quot;scsi&quot;, &quot;inquiry =
failed\n&quot;);<br>-=A0=A0 =A0=A0=A0=A0=A0=A0 return grub_errno;<br>+=A0=
=A0 =A0=A0 return err;<br>=A0=A0=A0 =A0=A0=A0=A0 }<br>=A0<br>=A0=A0=A0 =A0=
=A0 grub_dprintf (&quot;scsi&quot;, &quot;inquiry: devtype=3D0x%02x removab=
le=3D%d\n&quot;,<br>
Error wasn&#39;t propagated which caused double closing which resulted in s=
igsegv. With another hunk (adding grub-error) this hunk wouldn&#39;t be nec=
essary but I consider construction<br>err =3D ....;<br>if (err)<br>=A0 retu=
rn err;<br>
more logical than<br>err =3D ....;<br>
if (err)<br>
=A0 return grub_errno;<br>
<br>@@ -306,7 +307,6 @@ grub_scsi_open (const char *name, grub_disk_t disk)=
<br>=A0<br>=A0=A0=A0 =A0=A0 return GRUB_ERR_NONE;<br>=A0=A0=A0 =A0}<br>-=A0=
=A0=A0 }<br>=A0<br>=A0=A0 grub_free (scsi);<br>=A0Counterpart of first hunk=
<br>diff --git a/disk/usbms.c b/disk/usbms.c<br>
index 3c7ebaf..f67f918 100644<br>--- a/disk/usbms.c<br>+++ b/disk/usbms.c<b=
r>@@ -226,7 +226,7 @@ grub_usbms_transfer (struct grub_scsi *scsi, grub_siz=
e_t cmdsize, char *cmd,<br>=A0<br>=A0 retry:<br>=A0=A0 if (retrycnt =3D=3D =
0)<br>-=A0=A0=A0 return err;<br>
+=A0=A0=A0 return grub_error (GRUB_ERR_IO, &quot;USB Mass Storage stalled&q=
uot;);<br>=A0<br>=A0=A0 /* Setup the request.=A0 */<br>=A0=A0 grub_memset (=
&amp;cbw, 0, sizeof (cbw));<br><br>when retry numbers failed returned error=
 was ERR_NONE even if nothing was read<br>
@@ -246,6 +246,7 @@ grub_usbms_transfer (struct grub_scsi *scsi, grub_size_=
t cmdsize, char *cmd,<br>=A0=A0=A0=A0=A0=A0 if (err =3D=3D GRUB_USB_ERR_STA=
LL)<br>=A0=A0=A0 =A0{<br>=A0=A0=A0 =A0=A0 grub_usb_clear_halt (dev-&gt;dev,=
 dev-&gt;out-&gt;endp_addr);<br>
+=A0=A0 =A0=A0 retrycnt--;<br>=A0=A0=A0 =A0=A0 goto retry;<br>=A0=A0=A0 =A0=
}<br>=A0=A0=A0=A0=A0=A0 return grub_error (GRUB_ERR_IO, &quot;USB Mass Stor=
age request failed&quot;);;<br>retrycnt wasn&#39;t decreased which caused g=
rub2 to retry infinitely hence a hang. <br>
diff --git a/include/grub/usb.h b/include/grub/usb.h<br>index 8dd3b6e..d6d9=
a3e 100644<br>--- a/include/grub/usb.h<br>+++ b/include/grub/usb.h<br>@@ -2=
04,4 +204,9 @@ grub_usb_get_config_interface (struct grub_usb_desc_config *=
config)<br>
=A0=A0 return interf;<br>=A0}<br>=A0<br>+#ifdef GRUB_UTIL<br>+grub_err_t gr=
ub_libusb_init (void);<br>+grub_err_t grub_libusb_fini (void);<br>+#endif<b=
r>+<br>=A0#endif /* GRUB_USB_H */<br>diff --git a/util/grub-emu.c b/util/gr=
ub-emu.c<br>
index c133dbe..2621d18 100644<br>--- a/util/grub-emu.c<br>+++ b/util/grub-e=
mu.c<br>@@ -39,6 +39,10 @@<br>=A0<br>=A0#include &lt;grub_emu_init.h&gt;<br=
>=A0<br>+#if HAVE_USB_H<br>+#include &lt;grub/usb.h&gt;<br>+#endif<br>+<br>=
=A0/* Used for going back to the main function.=A0 */<br>
=A0jmp_buf main_env;<br>=A0<br>@@ -223,6 +227,10 @@ main (int argc, char *a=
rgv[])<br>=A0=A0 if (setjmp (main_env) =3D=3D 0)<br>=A0=A0=A0=A0 grub_main =
();<br>=A0<br>+#if HAVE_USB_H<br>+=A0 grub_libusb_fini ();<br>+#endif<br>+<=
br>=A0=A0 grub_fini_all ();<br>
=A0<br>=A0=A0 grub_machine_fini ();<br>Previous hunks just fixed warnings<b=
r>diff --git a/util/usb.c b/util/usb.c<br>index e1d8c71..4ca1c10 100644<br>=
--- a/util/usb.c<br>+++ b/util/usb.c<br>@@ -51,6 +51,7 @@ grub_libusb_devic=
es (void)<br>
=A0=A0=A0=A0=A0=A0 for (usbdev =3D bus-&gt;devices; usbdev; usbdev =3D usbd=
ev-&gt;next)<br>=A0=A0=A0 =A0{<br>=A0=A0=A0 =A0=A0 struct usb_device_descri=
ptor *desc =3D &amp;usbdev-&gt;descriptor;<br>+=A0=A0 =A0=A0 grub_err_t err=
;<br>=A0<br>=A0=A0=A0 =A0=A0 if (! desc-&gt;bcdUSB)<br>
=A0=A0=A0 =A0=A0=A0=A0 continue;<br>@@ -62,7 +63,9 @@ grub_libusb_devices (=
void)<br>=A0=A0=A0 =A0=A0 dev-&gt;data =3D usbdev;<br>=A0<br>=A0=A0=A0 =A0=
=A0 /* Fill in all descriptors.=A0 */<br>-=A0=A0 =A0=A0 grub_usb_device_ini=
tialize (dev);<br>+=A0=A0 =A0=A0 err =3D grub_usb_device_initialize (dev);<=
br>
+=A0=A0 =A0=A0 if (err)<br>+=A0=A0 =A0=A0=A0=A0 continue;<br>=A0<br>=A0=A0=
=A0 =A0=A0 /* Register the device.=A0 */<br>=A0=A0=A0 =A0=A0 grub_usb_devs[=
last++] =3D dev;<br>When device couldn&#39;r be initialized (e.g. because o=
f privilege problem) it was still added to list. Subsequent access created =
sigsegv<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
Regarding the compile warning fix, I would try to make<br>
grub_libusb_init() and grub_libusb_fini() appear in grub_emu_init.h<br>
rather than declare them elsewhere.<br>
</blockquote><div>I was inspired by previous example of disk subsystems:<br=
>#ifdef GRUB_UTIL<br>void grub_raid_init (void);<br>void grub_raid_fini (vo=
id);<br>void grub_lvm_init (void);<br>void grub_lvm_fini (void);<br>#endif<=
br>
file: include/grub/disk.h <br></div><blockquote class=3D"gmail_quote" style=
=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; p=
adding-left: 1ex;"><br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--00163662e5c668343a046cb58b08--


