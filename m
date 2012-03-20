Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA0gU-00013B-Eo
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 11:09:14 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35816)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0gJ-00011j-MJ
	for grub-devel@gnu.org; Tue, 20 Mar 2012 11:09:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0g9-0007AB-Cs
	for grub-devel@gnu.org; Tue, 20 Mar 2012 11:09:03 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:37294)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SA0g9-00079m-4L
	for grub-devel@gnu.org; Tue, 20 Mar 2012 11:08:53 -0400
Received: by eaal1 with SMTP id l1so69577eaa.0
	for <grub-devel@gnu.org>; Tue, 20 Mar 2012 08:08:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=JGiVx/GtPm7zkDHmgkO1a/gKBYbyDSiaUgzoXGwsNNM=;
	b=ImrxopQKAFSfiUtADzeThm+P6hqV04cTbq4THe1L395nbBR3Id+LZ3LcMrXPBEr2OU
	HBgAnPmpDG+aMU3X/58aPjkL68mwoxUL4Pib0eaJG7Wk6VteQdkaex7Z8g4Kq5TiUckW
	YLhRcViKtgyH67FBiMxXUxwahUXGW0eAHvWnYeRZblFfxin4euIjXak++MvCXxT6xGxh
	jvrUVYgXxd9Ezfz9uzFG9pg1o9lk5TgeAlhebTwrOfJW8aURYHHD3JZPFRQemtL56lQP
	A6HTBmsHvrGTAqx/ojyeB4Wlxq7w3k9DzTgxIud2o/+OkEZ6i0XlylOkqZWmQJeptJs0
	08dQ==
Received: by 10.213.28.9 with SMTP id k9mr60528ebc.284.1332256130807;
	Tue, 20 Mar 2012 08:08:50 -0700 (PDT)
Received: from fedora.x201.phnet (vpn-global-145-dhcp.ethz.ch.
	[129.132.211.145])
	by mx.google.com with ESMTPS id p57sm6102259eei.8.2012.03.20.08.08.48
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 20 Mar 2012 08:08:49 -0700 (PDT)
Message-ID: <4F689D7F.3090804@gmail.com>
Date: Tue, 20 Mar 2012 16:08:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.1) Gecko/20120216 Thunderbird/10.0.1
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Configure options questions
References: <1813456438.243187.1332255132118.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
In-Reply-To: <1813456438.243187.1332255132118.JavaMail.root@sz0019a.westchester.pa.mail.comcast.net>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig83488A8F5BD793089F737E07"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.215.169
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
X-List-Received-Date: Tue, 20 Mar 2012 15:09:13 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig83488A8F5BD793089F737E07
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 20.03.2012 15:52, jlcenter@comcast.net wrote:
>
> ----- Original Message -----
> From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>
> To: grub-devel@gnu.org
> Sent: Tuesday, March 20, 2012 10:36:07 AM
> Subject: Re: Configure options questions
>
> On 20.03.2012 15:16, jlcenter@comcast.net wrote:
>> ----- Original Message -----
>> From: "Vladimir '=CF=86-coder/phcoder' Serbinenko" <phcoder@gmail.com>=

>> To: grub-devel@gnu.org
>> Sent: Tuesday, March 20, 2012 6:33:56 AM
>> Subject: Re: Configure options questions
>>
>> On 20.03.2012 03:59, jlcenter@comcast.net wrote:
>>> various modules
>> Exact error message?
>>
>> Unfortunately, the messages scrolled by so quickly I wasn't able to se=
e which ones.  In /etc/default/grub, I had added:
>>
>> GRUB_PRELOAD_MODULES=3D"raid mdraid1x part_gpt btrfs"
>>
>> I think it was these.  They were added to grub.cfg by the 00_header wh=
en I ran grub-mkconfig.  Is there a way to get grub to pause on error, or=
 to step through its execution at boot, so that I can capture which ones =
exactly?
> The most likely reason is either lack of fonts or of language (e.g.
> there is no en_US)
>
> Ok, /boot/grub/fonts has unicode.pf2, /boot/grub/local has en_AU.mo, en=
_CA.mo & en_GB.mo, but no en_US*, & /boot/grub/themes/starfield/ has the =
following:
>
> blob_w.png        boot_menu_w.png       terminal_box_e.png
> boot_menu_c.png   COPYING.CC-BY-SA-3.0  terminal_box_ne.png
> boot_menu_e.png   dejavu.pf2            terminal_box_n.png
> boot_menu_ne.png  README                terminal_box_nw.png
> boot_menu_n.png   slider_c.png          terminal_box_se.png
> boot_menu_nw.png  slider_n.png          terminal_box_s.png
> boot_menu_se.png  slider_s.png          terminal_box_sw.png
> boot_menu_s.png   starfield.png         terminal_box_w.png
> boot_menu_sw.png  terminal_box_c.png    theme.txt
>
> Since en_US is missing, should I manually add it from /usr/share/i18n/l=
ocales/?
No need this error is not fatal and has no influence on anything else
other than the lack of localisation.
> Thanks.
>
>     -John
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig83488A8F5BD793089F737E07
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk9onX8ACgkQNak7dOguQgkkXQD8Dk1a3Zmx8PTPXcoPz4M07Ih9
LDDOSoVzdb6gm/FY6r4A/0+LZP1sitQ+0t3ZiLFfykLam6bTYWjY1gtFaQlM6KHt
=GoYW
-----END PGP SIGNATURE-----

--------------enig83488A8F5BD793089F737E07--

