Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA28Y-0002EV-5r
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 12:42:18 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52109)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SA289-0002DI-3p
	for grub-devel@gnu.org; Tue, 20 Mar 2012 12:42:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SA282-0000xD-S7
	for grub-devel@gnu.org; Tue, 20 Mar 2012 12:41:52 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:48313)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1SA282-0000x9-Lz
	for grub-devel@gnu.org; Tue, 20 Mar 2012 12:41:46 -0400
Received: from mail-qc0-f169.google.com (mail-qc0-f169.google.com
	[209.85.216.169])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id DB9281B403F
	for <grub-devel@gnu.org>; Tue, 20 Mar 2012 16:41:43 +0000 (UTC)
Received: by qcsd16 with SMTP id d16so129603qcs.0
	for <grub-devel@gnu.org>; Tue, 20 Mar 2012 09:41:41 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.229.75.138 with SMTP id y10mr222526qcj.110.1332261701800; Tue,
	20 Mar 2012 09:41:41 -0700 (PDT)
Received: by 10.229.214.134 with HTTP; Tue, 20 Mar 2012 09:41:39 -0700 (PDT)
In-Reply-To: <CAFMg86skipN_DiG-Zd5WfkgJ5wpyXhSkLKDzHXSm1d-pAjBGjQ@mail.gmail.com>
References: <CAJ0EP43tibYNObqs_tjZ8=FqzP-jE7Fh=7X9n2RkzDcvK3_uWA@mail.gmail.com>
	<CAFMg86skipN_DiG-Zd5WfkgJ5wpyXhSkLKDzHXSm1d-pAjBGjQ@mail.gmail.com>
Date: Tue, 20 Mar 2012 12:41:39 -0400
Message-ID: <CAJ0EP40F4t7xw_KtHXnGbLeQX9xPv4VfoJbe15TAwdhfDbYpsQ@mail.gmail.com>
Subject: Re: grub-mkconfig_lib fails to detect sort -V option
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 140.211.166.183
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
X-List-Received-Date: Tue, 20 Mar 2012 16:42:17 -0000

On Mon, Mar 19, 2012 at 4:46 PM, Piscium <groknok@gmail.com> wrote:
> On 13 March 2012 03:32, Mike Gilbert <floppym@gentoo.org> wrote:
>> With the release of linux-3.2.10, I found grub-mkconfig is improperly
>> sorting my kernels.
>>
>> Generating grub.cfg ...
>> Found linux image: /boot/vmlinuz-3.2.9
>> Found linux image: /boot/vmlinuz-3.2.9.old
>> Found linux image: /boot/vmlinuz-3.2.8
>> Found linux image: /boot/vmlinuz-3.2.8.old
>> Found linux image: /boot/vmlinuz-3.2.7
>> Found linux image: /boot/vmlinuz-3.2.7.old
>> Found linux image: /boot/vmlinuz-3.2.6
>> Found linux image: /boot/vmlinuz-3.2.5
>> Found linux image: /boot/vmlinuz-3.2.10
>>
>> It looks like a simple typo in grub-mkconfig_lib. Patch below.
>>
>>
>> =3D=3D=3D modified file 'util/grub-mkconfig_lib.in'
>> --- util/grub-mkconfig_lib.in =C2=A0 2012-03-04 22:13:16 +0000
>> +++ util/grub-mkconfig_lib.in =C2=A0 2012-03-13 03:31:29 +0000
>> @@ -193,7 +193,7 @@
>> =C2=A0 =C2=A0 no)
>> =C2=A0 =C2=A0 =C2=A0 LC_ALL=3DC sort -n;;
>> =C2=A0 =C2=A0 *)
>> - =C2=A0 =C2=A0 =C2=A0if sort -v </dev/null > /dev/null 2>&1; then
>> + =C2=A0 =C2=A0 =C2=A0if sort -V </dev/null > /dev/null 2>&1; then
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0 version_sort_sort_has_v=3Dyes
>> =C2=A0 =C2=A0 =C2=A0 =C2=A0LC_ALL=3DC sort -V
>> =C2=A0 =C2=A0 =C2=A0 else
>
> Replacing "sort -n" with "sort -V" in
> /usr/local/lib/grub/grub-mkconfig_lib fixed this issue for me (with
> Fedora kernels).
>
> I was wondering if this fix will go into the upcoming grub 2.0.0?
>

phcoder committed a fix yesterday.

