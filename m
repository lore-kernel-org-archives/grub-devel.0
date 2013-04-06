Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UOZvp-0006ib-89
	for mharc-grub-devel@gnu.org; Sat, 06 Apr 2013 16:41:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39574)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZvh-0006iS-BG
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:41:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZvd-00057L-6Y
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:41:41 -0400
Received: from mail-pa0-f48.google.com ([209.85.220.48]:64301)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bryanhundven@gmail.com>) id 1UOZvc-000576-Vo
	for grub-devel@gnu.org; Sat, 06 Apr 2013 16:41:37 -0400
Received: by mail-pa0-f48.google.com with SMTP id lj1so2561369pab.7
	for <grub-devel@gnu.org>; Sat, 06 Apr 2013 13:41:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:from:content-type:message-id:mime-version:subject:date
	:references:to:in-reply-to:x-mailer;
	bh=DVDUSR06wEXx7vdImUtGmPVKJa+L+rKxZO5dY/wK/Mg=;
	b=gVIFmsad6lNjgRQkpYE+8alRSjIU4s1/ZC+KHqqVSqVZwbRSzSLBt692y5/U41FEaK
	R302yuqGssSSp4VEMWTGGqYEWpfebRH6EeRaFXOOMqNfMRFyd6OFZu9XNL6sGnfFiCtv
	6MMJXc+8uCpy+Vg8DGZPN6BdDt8QscuiSqGY1gCR5SeCk9mBNtPHSGVeSK+XMPiHXg6U
	3SoVUpNuFkdTKb7xo4IcBgXxpHdMhLV7xK1ztIFIcLcywOx5fVJah5+yw8PHu/gssHGc
	XeV/F9JSdez2jxW6VwqfKGQ/rr3lGNJJwjb686PKU7k75y90yas9ncgQC4EWhzCstSgo
	Y1aA==
X-Received: by 10.66.166.104 with SMTP id zf8mr10546317pab.166.1365280895851; 
	Sat, 06 Apr 2013 13:41:35 -0700 (PDT)
Received: from funtasia.pk5001z (174-21-151-40.tukw.qwest.net. [174.21.151.40])
	by mx.google.com with ESMTPS id g8sm20064832pae.7.2013.04.06.13.41.32
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 06 Apr 2013 13:41:34 -0700 (PDT)
From: Bryan Hundven <bryanhundven@gmail.com>
Content-Type: multipart/mixed;
	boundary="Apple-Mail=_0A9DC528-3D6B-4E38-9142-1D24B24BD1FC"
Message-Id: <4810BA92-0696-4890-A686-8B75DE625283@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 6.3 \(1503\))
Subject: Re: [PATCH] docs/grub-dev.texi: Fix out of place @itemize and fix
	makeinfo warnings
Date: Sat, 6 Apr 2013 13:41:30 -0700
References: <95B3256D-334D-45E6-AE41-5A1BD5FDBB02@gmail.com>
	<51607C38.7010101@gmail.com>
	<B9655C5E-7326-4CE2-A82F-CA1CD41D435A@gmail.com>
	<5160816E.5020405@gmail.com>
	<EA668640-B16F-4FF3-9315-EB6A61241E41@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <EA668640-B16F-4FF3-9315-EB6A61241E41@gmail.com>
X-Mailer: Apple Mail (2.1503)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.48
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
X-List-Received-Date: Sat, 06 Apr 2013 20:41:48 -0000


--Apple-Mail=_0A9DC528-3D6B-4E38-9142-1D24B24BD1FC
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


On Apr 6, 2013, at 1:13 PM, Bryan Hundven <bryanhundven@gmail.com> =
wrote:

> On Apr 6, 2013, at 1:11 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
>> On 06.04.2013 21:58, Bryan Hundven wrote:
>>=20
>>> On Apr 6, 2013, at 12:49 PM, Vladimir '=CF=86-coder/phcoder' =
Serbinenko <phcoder@gmail.com> wrote:
>>>=20
>>>> On 04.04.2013 22:19, Bryan Hundven wrote:
>>>>=20
>>>>> In @node Bitmap_API, @itemize is not in the @subsection, and =
causes makeinfo to return 1.
>>>>=20
>>>> I wasn't able to reproduce this. At all.
>>>=20
>>> I got this issue with texinfo-5.1. If I move this @itemize after the =
@subsection, the build for grub completes for me.
>>> Maybe previous version of makeinfo are less lenient on the placement =
of @itemize?
>>>=20
>>=20
>> Upgrading to 5.1 made this problem appear here as well
>>=20
>>>>> Fix this and move sections in the texi to match the menu order to =
get rid of the warnings.
>>>>>=20
>>>>=20
>>>> It's better to change menu to match, than the other way round.
>>>=20
>>> Ok.
>>>=20
>>=20
>> Can you preapre the patch for it, so I'll commit it.
>=20
> Will do.

Attached is the patch. I'm still trying to get 'bzr send' to work right. =
Keep getting backtraces. I'll figure it out soon.

>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--Apple-Mail=_0A9DC528-3D6B-4E38-9142-1D24B24BD1FC
Content-Disposition: attachment;
	filename=fix-texinfo-5.1.patch
Content-Type: application/octet-stream;
	name="fix-texinfo-5.1.patch"
Content-Transfer-Encoding: 7bit

=== modified file 'ChangeLog'
--- ChangeLog	2013-04-06 18:49:02 +0000
+++ ChangeLog	2013-04-06 20:22:12 +0000
@@ -1,3 +1,8 @@
+2013-04-06  Bryan Hundven <bryanhundven@gmail.com>
+
+	* docs/grub-dev.texi: Move @itemize after @subsection to satisfy
+	texinfo-5.1.
+
 2013-04-06  Andrey Borzenkov <arvidjaar@gmail.com>
 
 	* conf/Makefile.extra-dist (EXTRA_DIST): Add

=== modified file 'docs/grub-dev.texi'
--- docs/grub-dev.texi	2012-05-22 07:15:28 +0000
+++ docs/grub-dev.texi	2013-04-06 20:17:43 +0000
@@ -1394,8 +1394,8 @@
 
 @node Bitmap API
 @section Bitmap API
-@itemize
 @subsection grub_video_bitmap_create
+@itemize
 @item Prototype:
 @example
 grub_err_t grub_video_bitmap_create (struct grub_video_bitmap **bitmap, unsigned int width, unsigned int height, enum grub_video_blit_format blit_format)


--Apple-Mail=_0A9DC528-3D6B-4E38-9142-1D24B24BD1FC--

