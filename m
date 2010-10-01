Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1g9t-00052T-8K
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 10:00:21 -0400
Received: from [140.186.70.92] (port=42658 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1g9p-00051D-LL
	for grub-devel@gnu.org; Fri, 01 Oct 2010 10:00:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1g9o-0007JK-AY
	for grub-devel@gnu.org; Fri, 01 Oct 2010 10:00:17 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:44675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1g9o-0007JG-2l
	for grub-devel@gnu.org; Fri, 01 Oct 2010 10:00:16 -0400
Received: by iwn33 with SMTP id 33so6010344iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 07:00:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=tS/Ko3iyxsfGGvCyxERlF5SSH7gFcd0b0M4UcfpgTPQ=;
	b=qUteAyfZ3G4I9BmCAABlXBUJx0yxYvrByIgYDClRaulr05p6f6SVvx8E1a3OokRgzN
	tVg0TJ3IZ9br+Ah7+HWDPwLeGAa2Efmws8EIMPY+KNNyNs0wewX+PgPMZbyECOrF95pO
	vUN5qkfHqK3HWDCtG08/H1MCEdEB1L6yn9QFw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kz76lrSroXBgOyZJTpWQAJIqNiQsgT75E5dsoEjt/Nnbiq+M9uasNHbLT5kQUD5VTf
	vx0R8RYR548eVGUCoB4zn28k6Hpq1b1WBMO3jLt3M7T0FJMHgLLSOL9Wc2rsAnIG50Wl
	ereVUm3X5aVfsSfOMIjVuO5Q+D31MEOUgA5Nc=
MIME-Version: 1.0
Received: by 10.231.146.135 with SMTP id h7mr5655696ibv.149.1285941615442;
	Fri, 01 Oct 2010 07:00:15 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 07:00:15 -0700 (PDT)
In-Reply-To: <AANLkTi=1VAu8n8ibJwb6aPiA0T+ogzVu8HFLcbcewJFu@mail.gmail.com>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
	<4CA5D0A0.70107@gmail.com>
	<AANLkTi=1VAu8n8ibJwb6aPiA0T+ogzVu8HFLcbcewJFu@mail.gmail.com>
Date: Fri, 1 Oct 2010 15:00:15 +0100
Message-ID: <AANLkTi=medbj2=Egu8d=2G4TTRaCwhCcMqpoX7B0Pj+z@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 14:00:19 -0000

2010/10/1 Piscium <groknok@gmail.com>:
> 2010/10/1 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
>
>> Upgrade

So far I have only used grub2 released versions, downloaded as tar files.

How to get the main development version (hopefully relatively solid)?
I suppose with
    bzr branch xxxx
but what is xxxx?

The wiki is not that clear. I found this, but am not sure if it is the
best version:
http://grub.enbug.org/ExperimentalBranch

