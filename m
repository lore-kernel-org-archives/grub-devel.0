Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dej8y-0001gU-VY
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:36:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43700)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dej8r-0001fR-Op
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:36:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dej8m-0004tC-Hr
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:36:25 -0400
Received: from mail-yw0-x22f.google.com ([2607:f8b0:4002:c05::22f]:33321)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dej8m-0004sz-Dt
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:36:20 -0400
Received: by mail-yw0-x22f.google.com with SMTP id p68so3908961ywg.0
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:36:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=QfnelByZaD/T0ZVIOsFw4jl6ViHsuobyu1GUr2DbQqk=;
	b=NqqEkjP4Z6NvPcnkJJWDtvoUhjjfhQ9EJG5WmvegVXWI2ftDRlJCuIAaKFXVcs7yBy
	ks1lzrTRZNOrfoNXyOLfliqMrpqJRSEY0hQhRAxLaz4Gz0zVhCPEaEf7od7Q2KF4sP3L
	fAnkKOrGgc1mZIwKpCbtUHpn82zMpC2CrDgfJiYUwRXs/KADuXDl5dMhed7M1PVwU5QS
	devU3NsvaU6a8Kj+wyJ2a2nBzFl50TSpJ988V2eSPYU+Q4pg6Owxril0lyXPfxBdBwJg
	z0tMp40aakR7f48nox8Ls2va611KMC8SSDWLZD5CZTjwfSatVp39QynUyqDy5H8jvD8z
	QBVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=QfnelByZaD/T0ZVIOsFw4jl6ViHsuobyu1GUr2DbQqk=;
	b=HpKfc5WRtXTLYq3Uv6HgeuG+ckeqZ8p8CirV4m/CpUWms6E+IsxpLHJL4jC9eTXYbc
	ssiLYCsq/jfMJL7avt4sVfjHMon/uBQc6mG/YgmB15yuWXvyOO/qDDr8yt0AJaDTSd2X
	wOip9cFXEjFr25eevMy16CYRo+ddyakBg1+dobBjo0hn/F9cYxfyzDSje5TF1kBr2/gH
	IVsSsSSHoESjHWr+YZiyi5x0eJ0QxU1W+a2AWVQmfENguHk5bkMuhCIlj5IeQdzmerIT
	Y0Fsvi/dlK9LVMmxK+MdBgWQX8OhDkxUen+31g67OODSStg2Jf41zoIYDQdrEjExS7yP
	QK9A==
X-Gm-Message-State: AHYfb5jvhcD5lzxmQ1/nBWXYnH92HACbp9RLJaM0sbo0TCLEUZj9QIbz
	a2NESpn7cNZEcVWmAk09Ztzhm/jySlcb
X-Received: by 10.37.197.211 with SMTP id v202mr639560ybe.268.1502116579286;
	Mon, 07 Aug 2017 07:36:19 -0700 (PDT)
MIME-Version: 1.0
References: <CACgnt78wCzNMW-Qr57jvBRnhzwMi+0DthkJF-+NKVH=-XiBb5g@mail.gmail.com>
In-Reply-To: <CACgnt78wCzNMW-Qr57jvBRnhzwMi+0DthkJF-+NKVH=-XiBb5g@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:36:08 +0000
Message-ID: <CAEaD8JM-Y28Xp+8akQ1of5Hv3mh1-7sGxSyP-cSPFg2TioUiJw@mail.gmail.com>
Subject: Re: Decrypt AES(rijndael) file
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c1471aa1ea60505562ac5aa"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 14:36:31 -0000

--94eb2c1471aa1ea60505562ac5aa
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le Mon, Jul 10, 2017 =C3=A0 8:38 PM, Rafael Machado <
rafaelrodrigues.machado@gmail.com> a =C3=A9crit :

> Hi everyone
>
> I need to find a way to decrypt a file at grub, and this file is encrypte=
d
> as AES256 (rijndael).
>
> This is far from being a complete task description. What do you want to d=
o
with decrypted content? What is cipher mode? ECB? CBC? XTS? CTR? GCM? Which
IV? Where does the key come from? Password? Key file? Result of some
computation? Which key derivation? PBKDF2? scrypt? Number of iterations?
Please specify your task more exactly. Even better detail what you want to
accomplish. What is your end goal?

> As far as I could check at grub source code, there is a lib
> (lib/libgcrypt-grub/cipher/rijndael.c), that implements this algorithm, f=
or
> encryption and decryption.
>
> Is there any existing command that I could do this decryption? (I tried
> but didn't find anything like this. Just partitions decryption seems to b=
e
> supported, not files decryption.)
>
> I was able to compile grub and insmod the gcry_rijndael.mod, but was not
> able to do anything with this mod (command). Is there any dependence this
> mod need to have installed to make something?
>
> Thanks and Regards
> Rafael Machado
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c1471aa1ea60505562ac5aa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Mon, Jul 10, 2017 =C3=A0=C2=A08:38 PM, Rafael Machado &lt;<a href=3D"mai=
lto:rafaelrodrigues.machado@gmail.com">rafaelrodrigues.machado@gmail.com</a=
>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=
=3D"ltr">Hi everyone<div><br></div><div>I need to find a way to decrypt a f=
ile at grub, and this file is encrypted as AES256 (rijndael).</div><div><br=
></div></div></blockquote><div>This is far from being a complete task descr=
iption. What do you want to do with decrypted content? What is cipher mode?=
 ECB? CBC? XTS? CTR? GCM? Which IV? Where does the key come from? Password?=
 Key file? Result of some computation? Which key derivation? PBKDF2? scrypt=
? Number of iterations?</div><div>Please specify your task more exactly. Ev=
en better detail what you want to accomplish. What is your end goal?</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div></div><div>As far as I =
could check at grub source code, there is a lib (lib/libgcrypt-grub/cipher/=
rijndael.c), that implements this algorithm, for encryption and decryption.=
</div><div><br></div><div>Is there any existing command that I could do thi=
s decryption? (I tried but didn&#39;t find anything like this. Just partiti=
ons decryption seems to be supported, not files decryption.)</div><div><br>=
</div><div>I was able to compile grub and insmod the gcry_rijndael.mod, but=
 was not able to do anything with this mod (command). Is there any dependen=
ce this mod need to have installed to make something?</div><div><br></div><=
div>Thanks and Regards</div><div>Rafael Machado</div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--94eb2c1471aa1ea60505562ac5aa--

