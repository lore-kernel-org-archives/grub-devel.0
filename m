Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deize-00078I-OP
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39480)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deizb-00075r-HT
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deizW-0008HV-JP
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:51 -0400
Received: from mail-yw0-x22a.google.com ([2607:f8b0:4002:c05::22a]:36013)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deizW-0008HM-Et
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:46 -0400
Received: by mail-yw0-x22a.google.com with SMTP id u207so3642499ywc.3
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:26:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=ahWu8BA/apRy15m4x1ypYAxhubIQZUoAc9hLW6dV7DE=;
	b=SxCH7QQZsJmCY7dIDHaF085LmPjdSCl+XjYg4aMhVcBzU6fHQM6IsFUJtUIS4gztA3
	oHgqLTpbxWWnVlLhbawTA+KtbcgK1J/GIT7Yy7wwjEGbP28PdpkQMynKTigyBPyYYXjd
	p9q0BpmVRGagUzIr1MjeliJM0ksEQcF9AfYLxE+SIDEOaXtCUY8GK228HvMRBXkBkLGX
	eNBOg8X/RhyUNcuQtlmwaIs2BpouAo94XpxJhqD9jnugG3NL0qQDR9iTbq40ApfvUIjC
	5YnXe9JrTInh9XzI2O/yeyPwcoDSnAU4kVTBLBG3VSu/hPsLcUFZgWif1WroK+V0OPvB
	aGnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=ahWu8BA/apRy15m4x1ypYAxhubIQZUoAc9hLW6dV7DE=;
	b=NUHoJXoa7Sqmhp3RBVqDPMb5ED8qJt9aCBbP+265S1sAQoDQ1DkcsyYnXa1Gr/BH2t
	4GbfWYlpxkWJz3aS+cr9+iLNFONZACs04nQPeE+mPv8gX8DqbK6zxul9c8+RhUMw8O1c
	Ao7CPXwnDETFhNL+L61WX0xAqqwV60u12YsxufCFiwMIV5dDi5ACHLOpTVjGq0Ebnr4z
	1YMbb8kqQSl+AWk36xdKfUECWT0zaR3niLVttYnOLbskV3ZZVEvJlUe6lBCM9XJgktTJ
	WqtVvP9iPYmmaQwAyUnwaV16aiHH7LVrAPJmCUUppxRA8kv/fgQd/8nED7pkBUJnb2Vr
	UmZQ==
X-Gm-Message-State: AHYfb5jX8e03/yzTsy9ndvgVXX/ujDG2INVq6Di8IXi45+0zeazRQ/AL
	IcpFMORNFTZojTWmUP/HuBsTXi1dfXYP
X-Received: by 10.37.175.139 with SMTP id g11mr638913ybh.93.1502116005703;
	Mon, 07 Aug 2017 07:26:45 -0700 (PDT)
MIME-Version: 1.0
References: <b0c77d12-f330-2a68-d52c-ed204191c907@akeo.ie>
In-Reply-To: <b0c77d12-f330-2a68-d52c-ed204191c907@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:26:35 +0000
Message-ID: <CAEaD8JPQ35ceXNFCEeRLaAuZc9trG=DnB3oWTXGieQbBy7ifrA@mail.gmail.com>
Subject: Re: [PATCH 1/3] zfs: remove size_t typedef and use grub_size_t instead
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="089e082401e0ee774605562aa2a9"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22a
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
X-List-Received-Date: Mon, 07 Aug 2017 14:26:52 -0000

--089e082401e0ee774605562aa2a9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed, thanks

Le Thu, Aug 3, 2017 =C3=A0 6:12 PM, Pete Batard <pete@akeo.ie> a =C3=A9crit=
 :

> Regards,
>
> /Pete
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e082401e0ee774605562aa2a9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Committed, thanks</div><br><div class=3D"gmail_quote"><div=
 dir=3D"ltr">Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A06:12 PM, Pete Batard &lt;=
<a href=3D"mailto:pete@akeo.ie">pete@akeo.ie</a>&gt; a =C3=A9crit=C2=A0:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">Regards,<br>
<br>
/Pete<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e082401e0ee774605562aa2a9--

