Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHj4t-0006cJ-Sg
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 14:44:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHj4r-0006cC-Kg
	for grub-devel@gnu.org; Fri, 19 Jun 2009 14:44:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHj4m-0006aL-Oc
	for grub-devel@gnu.org; Fri, 19 Jun 2009 14:44:40 -0400
Received: from [199.232.76.173] (port=47011 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHj4m-0006a5-KA
	for grub-devel@gnu.org; Fri, 19 Jun 2009 14:44:36 -0400
Received: from mx20.gnu.org ([199.232.41.8]:43317)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MHj4l-0002St-KM
	for grub-devel@gnu.org; Fri, 19 Jun 2009 14:44:36 -0400
Received: from mail-bw0-f228.google.com ([209.85.218.228])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHj4k-00052B-CP
	for grub-devel@gnu.org; Fri, 19 Jun 2009 14:44:34 -0400
Received: by bwz28 with SMTP id 28so2142648bwz.26
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 11:44:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=p5z1YFfrIlmeBpNLsX8vENTXIsPCdlVVvy4L/iHu3to=;
	b=A6yLf4nldTzwuvgxeIyWAxwVO4kcHelM1plKYFp0EqY9cWlEcdZbTQSiSIhRkL/NGt
	Qb7OqEu4PhoZN0Y+xDNBCzD+XNCgJ0CCmRphAkjsH2Vu8ioKHpcnRk3Kbdl3RSbiQcfk
	Vmzv5koRO67sJxAT7S6yZwc8I0MZc34ox6M+w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=BZDKpzZPouGoMb9LGSoPPnlZOHLlvvgbA5QqWJ19Z8fuXoVvgnDlnRyh1FEdGUrVJQ
	FoSjSOr6HLiide+RoBURMn3t922J0dGQDd4MMSzLvq77qEokIUQWWjHyacBD4KG9QLDV
	c6fLp82UHrF0/orwg0OEV9Lwqw8ZKSlCbInhA=
MIME-Version: 1.0
Received: by 10.204.116.9 with SMTP id k9mr2811502bkq.164.1245437071281; Fri, 
	19 Jun 2009 11:44:31 -0700 (PDT)
In-Reply-To: <1245430369.28417.46.camel@mj>
References: <d7ead6de0906190758l35021d68v6843251a42f1e0d2@mail.gmail.com>
	<1245424852.3431.30.camel@mj>
	<d7ead6de0906190854p318610s969e23f4f63d1400@mail.gmail.com>
	<1245430369.28417.46.camel@mj>
Date: Fri, 19 Jun 2009 20:44:31 +0200
Message-ID: <d7ead6de0906191144p4fe95cc3r8b6d8087e71d1740@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0016368e2b1d39505e046cb7ea9c
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Fri, 19 Jun 2009 18:44:42 -0000

--0016368e2b1d39505e046cb7ea9c
Content-Type: multipart/alternative; boundary=0016368e2b1d395057046cb7ea9a

--0016368e2b1d395057046cb7ea9a
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, Jun 19, 2009 at 6:52 PM, Pavel Roskin <proski@gnu.org> wrote:

> OK, I understand you tried USB mass storage devices.
>
> I believe the paramount here is consistency.  There are several places
> in the code where grub_errno is returned.  In one place, grub_error() is
> returned.  It's important to fix all places at once.
>
> Also, please check other .open functions in other disk drivers.  In
> disk/fs_uuid.c, grub_error() is used.  The same is in disk/host.c.
>
> I see the standard is grub_error().  Let's do it for SCSI as well.
>
I don't understand what do you mean. grub_error () which don't come from
previous function

>
> Something is wrong with the logic in that function.  retrycnt is only
> changed in one place, and if it hits zero, we don't go to the retry
> label.  I think the condition can be removed.  I don't see how your
> change could have fixed anything in the behavior.
>
Wel it didn't fixed the logic completely just one case when it was wrong.
Sorry that patch was low-quality. My goal was to enable everything by
default and the bugs in long-unmaintained libusb code weren't something I
wanted to spend time on.

>
> > @@ -246,6 +246,7 @@ grub_usbms_transfer (struct grub_scsi *scsi,
> > grub_size_t cmdsize, char *cmd,
> >        if (err == GRUB_USB_ERR_STALL)
> >      {
> >        grub_usb_clear_halt (dev->dev, dev->out->endp_addr);
> > +      retrycnt--;
> >        goto retry;
> >      }
> >        return grub_error (GRUB_ERR_IO, "USB Mass Storage request
> > failed");;
> > retrycnt wasn't decreased which caused grub2 to retry infinitely hence
> > a hang.
>
> There are many instances of "goto retry" where you don't decrement
> retrycnt.  Then let's decrement retrycnt in the beginning.
>
> Generally, when making a change, please have a look if it needs to be
> done elsewhere.
>
> > --- a/util/usb.c
> > +++ b/util/usb.c
> > @@ -51,6 +51,7 @@ grub_libusb_devices (void)
> >        for (usbdev = bus->devices; usbdev; usbdev = usbdev->next)
> >      {
> >        struct usb_device_descriptor *desc = &usbdev->descriptor;
> > +      grub_err_t err;
> >
> >        if (! desc->bcdUSB)
> >          continue;
> > @@ -62,7 +63,9 @@ grub_libusb_devices (void)
> >        dev->data = usbdev;
> >
> >        /* Fill in all descriptors.  */
> > -      grub_usb_device_initialize (dev);
> > +      err = grub_usb_device_initialize (dev);
> > +      if (err)
> > +        continue;
>
It was clearing grub_errno

>
>
> >         Regarding the compile warning fix, I would try to make
> >         grub_libusb_init() and grub_libusb_fini() appear in
> >         grub_emu_init.h
> >         rather than declare them elsewhere.
> > I was inspired by previous example of disk subsystems:
> > #ifdef GRUB_UTIL
> > void grub_raid_init (void);
> > void grub_raid_fini (void);
> > void grub_lvm_init (void);
> > void grub_lvm_fini (void);
> > #endif
> > file: include/grub/disk.h
>
> I would check why it was needed.
>
It seems it's unnecessary. I removed them and it didn't generate any
warnings. Now I followed your recommendation and they build system with my
previous fixes picked it right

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

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--0016368e2b1d395057046cb7ea9a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 6:52 PM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
OK, I understand you tried USB mass storage devices.<br>
<br>
I believe the paramount here is consistency. =A0There are several places<br=
>
in the code where grub_errno is returned. =A0In one place, grub_error() is<=
br>
returned. =A0It&#39;s important to fix all places at once.<br>
<br>
Also, please check other .open functions in other disk drivers. =A0In<br>
disk/fs_uuid.c, grub_error() is used. =A0The same is in disk/host.c.<br>
<br>
I see the standard is grub_error(). =A0Let&#39;s do it for SCSI as well.<br=
>
<div class=3D"im"></div></blockquote><div>I don&#39;t understand what do yo=
u mean. grub_error () which don&#39;t come from previous function</div><blo=
ckquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204,=
 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im"><br>
</div>Something is wrong with the logic in that function. =A0retrycnt is on=
ly<br>
changed in one place, and if it hits zero, we don&#39;t go to the retry<br>
label. =A0I think the condition can be removed. =A0I don&#39;t see how your=
<br>
change could have fixed anything in the behavior.<br>
<div class=3D"im"></div></blockquote><div>Wel it didn&#39;t fixed the logic=
 completely just one case when it was wrong. Sorry that patch was low-quali=
ty. My goal was to enable everything by default and the bugs in long-unmain=
tained libusb code weren&#39;t something I wanted to spend time on. <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=
=3D"im"><br>
&gt; @@ -246,6 +246,7 @@ grub_usbms_transfer (struct grub_scsi *scsi,<br>
&gt; grub_size_t cmdsize, char *cmd,<br>
&gt; =A0 =A0 =A0 =A0if (err =3D=3D GRUB_USB_ERR_STALL)<br>
&gt; =A0 =A0 =A0{<br>
&gt; =A0 =A0 =A0 =A0grub_usb_clear_halt (dev-&gt;dev, dev-&gt;out-&gt;endp_=
addr);<br>
&gt; + =A0 =A0 =A0retrycnt--;<br>
&gt; =A0 =A0 =A0 =A0goto retry;<br>
&gt; =A0 =A0 =A0}<br>
&gt; =A0 =A0 =A0 =A0return grub_error (GRUB_ERR_IO, &quot;USB Mass Storage =
request<br>
&gt; failed&quot;);;<br>
&gt; retrycnt wasn&#39;t decreased which caused grub2 to retry infinitely h=
ence<br>
&gt; a hang.<br>
<br>
</div>There are many instances of &quot;goto retry&quot; where you don&#39;=
t decrement<br>
retrycnt. =A0Then let&#39;s decrement retrycnt in the beginning.<br>
<br>
Generally, when making a change, please have a look if it needs to be<br>
done elsewhere.<br>
<div class=3D"im"><br>
&gt; --- a/util/usb.c<br>
&gt; +++ b/util/usb.c<br>
&gt; @@ -51,6 +51,7 @@ grub_libusb_devices (void)<br>
&gt; =A0 =A0 =A0 =A0for (usbdev =3D bus-&gt;devices; usbdev; usbdev =3D usb=
dev-&gt;next)<br>
&gt; =A0 =A0 =A0{<br>
&gt; =A0 =A0 =A0 =A0struct usb_device_descriptor *desc =3D &amp;usbdev-&gt;=
descriptor;<br>
&gt; + =A0 =A0 =A0grub_err_t err;<br>
&gt;<br>
&gt; =A0 =A0 =A0 =A0if (! desc-&gt;bcdUSB)<br>
&gt; =A0 =A0 =A0 =A0 =A0continue;<br>
&gt; @@ -62,7 +63,9 @@ grub_libusb_devices (void)<br>
&gt; =A0 =A0 =A0 =A0dev-&gt;data =3D usbdev;<br>
&gt;<br>
&gt; =A0 =A0 =A0 =A0/* Fill in all descriptors. =A0*/<br>
&gt; - =A0 =A0 =A0grub_usb_device_initialize (dev);<br>
&gt; + =A0 =A0 =A0err =3D grub_usb_device_initialize (dev);<br>
&gt; + =A0 =A0 =A0if (err)<br>
&gt; + =A0 =A0 =A0 =A0continue;<br>
</div></blockquote><div>It was clearing grub_errno <br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); mar=
gin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<div class=3D"im"><br>
&gt; =A0 =A0 =A0 =A0 Regarding the compile warning fix, I would try to make=
<br>
&gt; =A0 =A0 =A0 =A0 grub_libusb_init() and grub_libusb_fini() appear in<br=
>
&gt; =A0 =A0 =A0 =A0 grub_emu_init.h<br>
&gt; =A0 =A0 =A0 =A0 rather than declare them elsewhere.<br>
&gt; I was inspired by previous example of disk subsystems:<br>
&gt; #ifdef GRUB_UTIL<br>
&gt; void grub_raid_init (void);<br>
&gt; void grub_raid_fini (void);<br>
&gt; void grub_lvm_init (void);<br>
&gt; void grub_lvm_fini (void);<br>
&gt; #endif<br>
&gt; file: include/grub/disk.h<br>
<br>
</div>I would check why it was needed.<br>
<font color=3D"#888888"></font></blockquote><div>It seems it&#39;s unnecess=
ary. I removed them and it didn&#39;t generate any warnings. Now I followed=
 your recommendation and they build system with my previous fixes picked it=
 right <br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><font color=
=3D"#888888"><br>
--<br>
</font><div><div></div><div class=3D"h5">Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--0016368e2b1d395057046cb7ea9a--
--0016368e2b1d39505e046cb7ea9c
Content-Type: text/x-diff; charset=US-ASCII; name="usbfix.diff"
Content-Disposition: attachment; filename="usbfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fw58x2a90

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA0MTg1NzIzLi42OWM4YWUx
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDIyICsxLDIyIEBA
CiAyMDA5LTA2LTE3ICBWbGFkaW1pciBTZXJiaW5lbmtvICA8cGhjb2RlckBnbWFpbC5jb20+CiAK
LQlFbmFibGUgYWxsIHRhcmdldHMgdGhhdCBjYW4gYmUgYnVpbHQgYnkgZGVmYXVsdAorCUZpeCBs
aWJ1c2IKIAotCSogY29uZmlndXJlLmM6IGVuYWJsZSBlZmllbXUgcnVudGltZSwgZ3J1Yi1lbXUs
IGdydWItZW11LXVzYiwKLQlncnViLW1rZm9udCBhbmQgZ3J1Yi1mc3Rlc3QgaWYgdGhleSBjYW4g
YmUgYnVpbHQKKwkqIE1ha2VmaWxlLmluIChMSUJVU0IpOiBuZXcgbWFjcm8KKwkqIGdlbm1rLnJi
IChVdGlsaXR5L3ByaW50X3RhaWwpOiBuZXcgbWV0aG9kCisJKFV0aWxpdHkvcnVsZSk6IHVzZSBp
bnRlcm1lZGlhcnkgdmFyaWFibGUgI3twcmVmaXh9X09CSkVDVFMKKwkodG9wIGxldmVsKTogY2Fs
bCB1dGlsLnByaW50X3RhaWwgYXQgdGhlIGVuZC4KIAogMjAwOS0wNi0xOSAgVmxhZGltaXIgU2Vy
YmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgogCiAJKiBkaXNrL3Njc2kuYyAoZ3J1Yl9zY3Np
X29wZW4pOiB1c2UgY29udGludWUgaW5zdGVhZCBvZiBiaWcgaWYKIAotMjAwOS0wNi0xNyAgVmxh
ZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorMjAwOS0wNi0xOSAgVmxhZGlt
aXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgogCi0JRml4IGxpYnVzYgorCUVuYWJs
ZSBhbGwgdGFyZ2V0cyB0aGF0IGNhbiBiZSBidWlsdCBieSBkZWZhdWx0CiAKLQkqIE1ha2VmaWxl
LmluIChMSUJVU0IpOiBuZXcgbWFjcm8KLQkqIGdlbm1rLnJiIChVdGlsaXR5L3ByaW50X3RhaWwp
OiBuZXcgbWV0aG9kCi0JKFV0aWxpdHkvcnVsZSk6IHVzZSBpbnRlcm1lZGlhcnkgdmFyaWFibGUg
I3twcmVmaXh9X09CSkVDVFMKLQkodG9wIGxldmVsKTogY2FsbCB1dGlsLnByaW50X3RhaWwgYXQg
dGhlIGVuZC4KKwkqIGNvbmZpZ3VyZS5jOiBlbmFibGUgZWZpZW11IHJ1bnRpbWUsIGdydWItZW11
LCBncnViLWVtdS11c2IsCisJZ3J1Yi1ta2ZvbnQgYW5kIGdydWItZnN0ZXN0IGlmIHRoZXkgY2Fu
IGJlIGJ1aWx0CiAKIDIwMDktMDYtMTggIFBhdmVsIFJvc2tpbiAgPHByb3NraUBnbnUub3JnPgog
CmRpZmYgLS1naXQgYS9kaXNrL3Njc2kuYyBiL2Rpc2svc2NzaS5jCmluZGV4IDM1M2U2MzkuLjI0
ZWJkYjYgMTAwNjQ0Ci0tLSBhL2Rpc2svc2NzaS5jCisrKyBiL2Rpc2svc2NzaS5jCkBAIC0yNDgs
NiArMjQ4LDcgQEAgZ3J1Yl9zY3NpX29wZW4gKGNvbnN0IGNoYXIgKm5hbWUsIGdydWJfZGlza190
IGRpc2spCiAgICAgewogICAgICAgaWYgKHAtPm9wZW4gKG5hbWUsIHNjc2kpKQogCWNvbnRpbnVl
OworCiAgICAgICBkaXNrLT5pZCA9ICh1bnNpZ25lZCBsb25nKSAic2NzaSI7IC8qIFhYWCAqLwog
ICAgICAgZGlzay0+ZGF0YSA9IHNjc2k7CiAgICAgICBzY3NpLT5kZXYgPSBwOwpAQCAtMjY2LDcg
KzI2Nyw3IEBAIGdydWJfc2NzaV9vcGVuIChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBk
aXNrKQogCXsKIAkgIGdydWJfZnJlZSAoc2NzaSk7CiAJICBncnViX2RwcmludGYgKCJzY3NpIiwg
ImlucXVpcnkgZmFpbGVkXG4iKTsKLQkgIHJldHVybiBncnViX2Vycm5vOworCSAgcmV0dXJuIGVy
cjsKIAl9CiAKICAgICAgIGdydWJfZHByaW50ZiAoInNjc2kiLCAiaW5xdWlyeTogZGV2dHlwZT0w
eCUwMnggcmVtb3ZhYmxlPSVkXG4iLApAQCAtMjkyLDcgKzI5Myw3IEBAIGdydWJfc2NzaV9vcGVu
IChjb25zdCBjaGFyICpuYW1lLCBncnViX2Rpc2tfdCBkaXNrKQogCXsKIAkgIGdydWJfZnJlZSAo
c2NzaSk7CiAJICBncnViX2RwcmludGYgKCJzY3NpIiwgIlJFQUQgQ0FQQUNJVFkgZmFpbGVkXG4i
KTsKLQkgIHJldHVybiBncnViX2Vycm5vOworCSAgcmV0dXJuIGVycjsKIAl9CiAKICAgICAgIC8q
IFNDU0kgYmxvY2tzIGNhbiBiZSBzb21ldGhpbmcgZWxzZSB0aGFuIDUxMiwgYWx0aG91Z2ggR1JV
QgpkaWZmIC0tZ2l0IGEvZGlzay91c2Jtcy5jIGIvZGlzay91c2Jtcy5jCmluZGV4IDNjN2ViYWYu
LjQwM2VkMTkgMTAwNjQ0Ci0tLSBhL2Rpc2svdXNibXMuYworKysgYi9kaXNrL3VzYm1zLmMKQEAg
LTIyMiwxMSArMjIyLDEyIEBAIGdydWJfdXNibXNfdHJhbnNmZXIgKHN0cnVjdCBncnViX3Njc2kg
KnNjc2ksIGdydWJfc2l6ZV90IGNtZHNpemUsIGNoYXIgKmNtZCwKICAgc3RydWN0IGdydWJfdXNi
bXNfY3N3IHN0YXR1czsKICAgc3RhdGljIGdydWJfdWludDMyX3QgdGFnID0gMDsKICAgZ3J1Yl91
c2JfZXJyX3QgZXJyID0gR1JVQl9VU0JfRVJSX05PTkU7Ci0gIGludCByZXRyeWNudCA9IDM7Cisg
IGludCByZXRyeWNudCA9IDMgKyAxOwogCiAgcmV0cnk6CisgIHJldHJ5Y250LS07CiAgIGlmIChy
ZXRyeWNudCA9PSAwKQotICAgIHJldHVybiBlcnI7CisgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX0lPLCAiVVNCIE1hc3MgU3RvcmFnZSBzdGFsbGVkIik7CiAKICAgLyogU2V0dXAgdGhl
IHJlcXVlc3QuICAqLwogICBncnViX21lbXNldCAoJmNidywgMCwgc2l6ZW9mIChjYncpKTsKQEAg
LTMwNSw5ICszMDYsNyBAQCBncnViX3VzYm1zX3RyYW5zZmVyIChzdHJ1Y3QgZ3J1Yl9zY3NpICpz
Y3NpLCBncnViX3NpemVfdCBjbWRzaXplLCBjaGFyICpjbWQsCiAgICAgICBncnViX3VzYl9jbGVh
cl9oYWx0IChkZXYtPmRldiwgZGV2LT5pbi0+ZW5kcF9hZGRyKTsKICAgICAgIGdydWJfdXNiX2Ns
ZWFyX2hhbHQgKGRldi0+ZGV2LCBkZXYtPm91dC0+ZW5kcF9hZGRyKTsKIAotICAgICAgcmV0cnlj
bnQtLTsKLSAgICAgIGlmIChyZXRyeWNudCkKLQlnb3RvIHJldHJ5OworICAgICAgZ290byByZXRy
eTsKICAgICB9CiAKICAgaWYgKHN0YXR1cy5zdGF0dXMpCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dy
dWIvZGlzay5oIGIvaW5jbHVkZS9ncnViL2Rpc2suaAppbmRleCBhNDdlMTEzLi44YjU2NDQ4IDEw
MDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZGlzay5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9kaXNrLmgK
QEAgLTE3MywxMSArMTczLDQgQEAgc3RydWN0IGdydWJfZGlza19hdGFfcGFzc190aHJvdWdoX3Bh
cm1zCiBleHRlcm4gZ3J1Yl9lcnJfdCAoKiBFWFBPUlRfVkFSKGdydWJfZGlza19hdGFfcGFzc190
aHJvdWdoKSkgKGdydWJfZGlza190LAogCQkgICBzdHJ1Y3QgZ3J1Yl9kaXNrX2F0YV9wYXNzX3Ro
cm91Z2hfcGFybXMgKik7CiAKLSNpZmRlZiBHUlVCX1VUSUwKLXZvaWQgZ3J1Yl9yYWlkX2luaXQg
KHZvaWQpOwotdm9pZCBncnViX3JhaWRfZmluaSAodm9pZCk7Ci12b2lkIGdydWJfbHZtX2luaXQg
KHZvaWQpOwotdm9pZCBncnViX2x2bV9maW5pICh2b2lkKTsKLSNlbmRpZgotCiAjZW5kaWYgLyog
ISBHUlVCX0RJU0tfSEVBREVSICovCmRpZmYgLS1naXQgYS91dGlsL2dydWItZW11LmMgYi91dGls
L2dydWItZW11LmMKaW5kZXggYzEzM2RiZS4uYmFkZWMxOCAxMDA2NDQKLS0tIGEvdXRpbC9ncnVi
LWVtdS5jCisrKyBiL3V0aWwvZ3J1Yi1lbXUuYwpAQCAtMTkyLDEwICsxOTIsNiBAQCBtYWluIChp
bnQgYXJnYywgY2hhciAqYXJndltdKQogICAvKiBYWFg6IFRoaXMgaXMgYSBiaXQgdW5wb3J0YWJs
ZS4gICovCiAgIGdydWJfdXRpbF9iaW9zZGlza19pbml0IChkZXZfbWFwKTsKIAotI2lmIEhBVkVf
VVNCX0gKLSAgZ3J1Yl9saWJ1c2JfaW5pdCAoKTsKLSNlbmRpZgotCiAgIGdydWJfaW5pdF9hbGwg
KCk7CiAKICAgLyogTWFrZSBzdXJlIHRoYXQgdGhlcmUgaXMgYSByb290IGRldmljZS4gICovCmRp
ZmYgLS1naXQgYS91dGlsL3VzYi5jIGIvdXRpbC91c2IuYwppbmRleCBlMWQ4YzcxLi5hNjg3ZWVh
IDEwMDY0NAotLS0gYS91dGlsL3VzYi5jCisrKyBiL3V0aWwvdXNiLmMKQEAgLTUxLDYgKzUxLDcg
QEAgZ3J1Yl9saWJ1c2JfZGV2aWNlcyAodm9pZCkKICAgICAgIGZvciAodXNiZGV2ID0gYnVzLT5k
ZXZpY2VzOyB1c2JkZXY7IHVzYmRldiA9IHVzYmRldi0+bmV4dCkKIAl7CiAJICBzdHJ1Y3QgdXNi
X2RldmljZV9kZXNjcmlwdG9yICpkZXNjID0gJnVzYmRldi0+ZGVzY3JpcHRvcjsKKwkgIGdydWJf
ZXJyX3QgZXJyOwogCiAJICBpZiAoISBkZXNjLT5iY2RVU0IpCiAJICAgIGNvbnRpbnVlOwpAQCAt
NjIsNyArNjMsMTIgQEAgZ3J1Yl9saWJ1c2JfZGV2aWNlcyAodm9pZCkKIAkgIGRldi0+ZGF0YSA9
IHVzYmRldjsKIAogCSAgLyogRmlsbCBpbiBhbGwgZGVzY3JpcHRvcnMuICAqLwotCSAgZ3J1Yl91
c2JfZGV2aWNlX2luaXRpYWxpemUgKGRldik7CisJICBlcnIgPSBncnViX3VzYl9kZXZpY2VfaW5p
dGlhbGl6ZSAoZGV2KTsKKwkgIGlmIChlcnIpCisJICAgIHsKKwkgICAgICBncnViX2Vycm5vID0g
R1JVQl9FUlJfTk9ORTsKKwkgICAgICBjb250aW51ZTsKKwkgICAgfQogCiAJICAvKiBSZWdpc3Rl
ciB0aGUgZGV2aWNlLiAgKi8KIAkgIGdydWJfdXNiX2RldnNbbGFzdCsrXSA9IGRldjsKQEAgLTcy
LDI3ICs3OCw2IEBAIGdydWJfbGlidXNiX2RldmljZXMgKHZvaWQpCiAgIHJldHVybiBHUlVCX1VT
Ql9FUlJfTk9ORTsKIH0KIAotZ3J1Yl9lcnJfdAotZ3J1Yl9saWJ1c2JfaW5pdCAodm9pZCkKLXsK
LSAgdXNiX2luaXQoKTsKLSAgdXNiX2ZpbmRfYnVzc2VzKCk7Ci0gIHVzYl9maW5kX2RldmljZXMo
KTsKLQotICBpZiAoZ3J1Yl9saWJ1c2JfZGV2aWNlcyAoKSkKLSAgICByZXR1cm4gZ3J1Yl9lcnJu
bzsKLQotICBncnViX3VzYl9jb250cm9sbGVyX2Rldl9yZWdpc3RlciAoJnVzYl9jb250cm9sbGVy
KTsKLQotICByZXR1cm4gMDsKLX0KLQotZ3J1Yl9lcnJfdAotZ3J1Yl9saWJ1c2JfZmluaSAodm9p
ZCkKLXsKLSAgcmV0dXJuIDA7Ci19Ci0KIAwKIGludAogZ3J1Yl91c2JfaXRlcmF0ZSAoaW50ICgq
aG9vaykgKGdydWJfdXNiX2RldmljZV90IGRldikpCkBAIC0xODksMyArMTc0LDIyIEBAIGdydWJf
dXNiX2J1bGtfd3JpdGUgKGdydWJfdXNiX2RldmljZV90IGRldiwKICAgdXNiX2Nsb3NlIChkZXZo
KTsKICAgcmV0dXJuIEdSVUJfVVNCX0VSUl9TVEFMTDsKIH0KKworR1JVQl9NT0RfSU5JVCAobGli
dXNiKQoreworICB1c2JfaW5pdCgpOworICB1c2JfZmluZF9idXNzZXMoKTsKKyAgdXNiX2ZpbmRf
ZGV2aWNlcygpOworCisgIGlmIChncnViX2xpYnVzYl9kZXZpY2VzICgpKQorICAgIHJldHVybjsK
KworICBncnViX3VzYl9jb250cm9sbGVyX2Rldl9yZWdpc3RlciAoJnVzYl9jb250cm9sbGVyKTsK
KworICByZXR1cm47Cit9CisKK0dSVUJfTU9EX0ZJTkkgKGxpYnVzYikKK3sKKyAgcmV0dXJuOwor
fQo=
--0016368e2b1d39505e046cb7ea9c--


