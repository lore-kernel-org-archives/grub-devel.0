Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1deizP-0006xM-Ml
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deizN-0006w6-JN
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1deizI-0008CO-I4
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:37 -0400
Received: from mail-yw0-x235.google.com ([2607:f8b0:4002:c05::235]:34170)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1deizI-0008CB-D3
	for grub-devel@gnu.org; Mon, 07 Aug 2017 10:26:32 -0400
Received: by mail-yw0-x235.google.com with SMTP id s143so3682619ywg.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 07:26:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=TJxyObsl0GgZftnWoNVbbREN5UYMLyxc9w3VGAFBlxk=;
	b=hC+YPZLqZ7I5BhKA3mRO1npfLIMYbLM9CP0Pr7I0Ke+Myq9lYr4+A49dpgvb3olq7R
	buLJereIdE1YVxHwmPTuAWe/GQLtmE/AzBaHggy8kdHfnOdb763W5Ff2qN5RjPTauzgF
	34sEOXnOMnADG5+YUVSRHM/oVT9Pd2UNXia9Qflacj64ZJIxgVDYo6nUPJoLZ2gJROs7
	Kj27jBc47bh75L11qyB4vwIqkB5ks/5dWlY4B4MG+jajr4sUPTUB55/57UYPe7uO7wzH
	w7n+Kjzzt63G2Izerk4RksbQ2YmYuuPLywQOt4KaHckwgMuaKLA00O45aBVPMFj3CsX3
	Jz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=TJxyObsl0GgZftnWoNVbbREN5UYMLyxc9w3VGAFBlxk=;
	b=mbt8OGWhlcRlxbHVxdAit79ISwCwwoTY4CoNRTRl10R9gU05Yd4xXd2jahj0/hC/eQ
	rt7wn8910OkSN3Jev+TvL+Z1v8weQ2S90dc+NvSkfN259tennutFWoE+fk2jGw57VDLy
	hIpF1xStULIbFCzvT8J4fOoJvxQWYgQF9loxcplel6i9srCRpw1kgA6kosHeIPLProCw
	yvDunaSCM1vtVQhlalNu2OMuYqUwvsEYQYmuLdZXDWOcJ7lGS2BWqcJwXxFq/KU/LUzM
	4Iit5uhAVFTjVucuJXrEgHZNntt0/Ra4R0955vh/FH9b+/bFc4CiaIQXE79M/XDoNrBA
	o//w==
X-Gm-Message-State: AHYfb5i5EuycCYDZItfufB/vujmqqClN7eQTGo7yHHU/Es+g8PR8DILk
	yDJ34dSUf1Oa4TLeFm8sfp2BQDAzo+xJ
X-Received: by 10.37.221.135 with SMTP id u129mr579109ybg.185.1502115991511;
	Mon, 07 Aug 2017 07:26:31 -0700 (PDT)
MIME-Version: 1.0
References: <c17e6c33-ca28-de38-8832-c5c46a728bb8@akeo.ie>
In-Reply-To: <c17e6c33-ca28-de38-8832-c5c46a728bb8@akeo.ie>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 14:26:21 +0000
Message-ID: <CAEaD8JNuP3ffwpMT=Mci5f8DLuHOcpan7kfZYNOPiB+NmxYByg@mail.gmail.com>
Subject: Re: [PATCH 3/3] io: add a GZ prefix to gzio specific defines
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114bc9d615ecee05562aa226"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::235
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
X-List-Received-Date: Mon, 07 Aug 2017 14:26:39 -0000

--001a114bc9d615ecee05562aa226
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

If you're already changing it could you used GRUB_GZ_ rather than GZ_
prefix?

Le Thu, Aug 3, 2017 =C3=A0 6:13 PM, Pete Batard <pete@akeo.ie> a =C3=A9crit=
 :

> Regards,
>
> /Pete
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114bc9d615ecee05562aa226
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">If you&#39;re already changing it could you used GRUB_GZ_ =
rather than GZ_ prefix?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr=
">Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A06:13 PM, Pete Batard &lt;<a href=3D"=
mailto:pete@akeo.ie">pete@akeo.ie</a>&gt; a =C3=A9crit=C2=A0:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">Regards,<br>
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

--001a114bc9d615ecee05562aa226--

