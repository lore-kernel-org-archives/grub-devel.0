Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5dHG-00079j-IM
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2011 08:16:34 -0400
Received: from [140.186.70.92] (port=37663 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5dHD-00079G-Mz
	for grub-devel@gnu.org; Fri, 01 Apr 2011 08:16:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5dHC-0004cV-Qa
	for grub-devel@gnu.org; Fri, 01 Apr 2011 08:16:31 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:35700)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q5dHC-0004c2-Ie
	for grub-devel@gnu.org; Fri, 01 Apr 2011 08:16:30 -0400
Received: by wyf19 with SMTP id 19so3412065wyf.0
	for <grub-devel@gnu.org>; Fri, 01 Apr 2011 05:16:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=zxjOaVeOfQZFW86fwK0cahu1cWnRC8jiB6Ylk0GtvAg=;
	b=IgVros0hFD23Wr7GC44v2ACec2ZNq2lC/tulyhUWXnvSZIUinGjS+Dsi04W2hzf/Ca
	d3JToWWVsv9BxrV59w3deCkg0jFi705lXYXKTC7X6WiZxXGSNczyNZxL3eYz0kUzRrLU
	S7fd9HKaiC7Osszf+pCtWkYZel/NYeAt76Nvw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=tSoA+vLNRdVH7DCxS41qiKqSnTqbAHN3kj6xwcxaR4tEz9QzzdUNY26Z/FoVwHsduF
	sMVRDzBBkBR0Aq+N2H3Nzt7gepsi+c+EpyNIuPWRAbm/ZoGuBHq3z5+vbQqdJPYxp3gB
	Jpsc8C6BS4QnyKWxJXNRzwOmvFdlq0DfQd84c=
Received: by 10.216.254.39 with SMTP id g39mr3647683wes.108.1301660189574;
	Fri, 01 Apr 2011 05:16:29 -0700 (PDT)
Received: from debian.x201.phnet (public-docking-hg-4-146.ethz.ch
	[129.132.244.146])
	by mx.google.com with ESMTPS id m73sm970502wej.16.2011.04.01.05.16.27
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 01 Apr 2011 05:16:28 -0700 (PDT)
Message-ID: <4D95C214.2000204@gmail.com>
Date: Fri, 01 Apr 2011 14:16:20 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: "Stelios A." <stelios.a@gmail.com>
References: <AANLkTi=F+Ow2tszKQ+FBDtwLSYgev=sJA6Pjubm1MSBs@mail.gmail.com>	<4D94D452.3010702@gmail.com>
	<BANLkTikqUkofwNNMBWQE=rLDzso8VUDj6w@mail.gmail.com>
In-Reply-To: <BANLkTikqUkofwNNMBWQE=rLDzso8VUDj6w@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig4BBD1E872E944164E70EA7C2"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Grub not working under software RAID
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Apr 2011 12:16:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig4BBD1E872E944164E70EA7C2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01.04.2011 13:53, Stelios A. wrote:
> Hi,
>
> It's been almost 2 months and that was a production server so reverted
> back to grub legacy.
>
>  =20
Please keep the list CC'ed. You don't need to do a complete install to
gather the info in question. Just launch the said commands from compile
directory, adding "./" when necessary.
> Thanks however
>
> 2011/3/31 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com=
>:
>  =20
>> On 08.02.2011 07:48, Stelios A. wrote:
>>    =20
>>> Hi all,
>>>
>>> I performed an upgrade from Lenny to Squeeze and didn't manage to
>>> install successfully the grub boot loader.
>>> See below the errors.
>>>
>>> ##################
>>> backup:/tmp# grub-install /dev/md0
>>> /usr/sbin/grub-probe: error: no such disk.
>>> Auto-detection of a filesystem of /dev/md0 failed.
>>> Please report this together with the output of "/usr/sbin/grub-probe
>>> --device-map=3D"/boot/grub/device.map" --target=3Dfs -v /boot/grub" t=
o
>>> <bug-grub@gnu.org>
>>>
>>> ###################
>>> backup:/tmp# /usr/sbin/grub-probe --device-map=3D"/boot/grub/device.m=
ap"
>>> --target=3Dfs -v /boot/grub
>>> /usr/sbin/grub-probe: info: changing current directory to /dev.
>>> /usr/sbin/grub-probe: info: changing current directory to net.
>>> /usr/sbin/grub-probe: info: changing current directory to shm.
>>> /usr/sbin/grub-probe: info: changing current directory to pts.
>>> /usr/sbin/grub-probe: info: opening md0.
>>> /usr/sbin/grub-probe: error: no such disk.
>>>
>>>
>>>      =20
>> Could you supply the output of following commands:
>> cat /proc/mdstat
>> grub-fstest -d all -c `ls /dev/sd?|wc -l` /dev/sd? ls -- -l
>>
>> as well as first and last 128K of every array member?
>>
>>    =20
>>> _______________________________________________
>>> Bug-grub mailing list
>>> Bug-grub@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/bug-grub
>>>
>>>
>>>      =20
>>
>> --
>> Regards
>> Vladimir '=CF=86-coder/phcoder' Serbinenko
>>
>>
>>
>>    =20
>
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig4BBD1E872E944164E70EA7C2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2VwhQACgkQNak7dOguQgmoBwD9EjtdYbt2cpnQz1qlh2oZm/Dm
gwiEtDyUJkQN0viYZREA/2uBQaUaDG7LjqEx6Y3UVLfPjxg2L7H9MRaISzfdKMvM
=LW/d
-----END PGP SIGNATURE-----

--------------enig4BBD1E872E944164E70EA7C2--

