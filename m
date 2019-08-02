Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1htTip-0001c2-Dp
	for mharc-grub-devel@gnu.org; Fri, 02 Aug 2019 05:19:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51339)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1htTin-0001bv-FH
 for grub-devel@gnu.org; Fri, 02 Aug 2019 05:19:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1htTim-00039W-I4
 for grub-devel@gnu.org; Fri, 02 Aug 2019 05:19:33 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c]:41810)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1htTim-000398-BS
 for grub-devel@gnu.org; Fri, 02 Aug 2019 05:19:32 -0400
Received: by mail-ed1-x52c.google.com with SMTP id p15so71709099eds.8
 for <grub-devel@gnu.org>; Fri, 02 Aug 2019 02:19:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=c7Lpp+LHsXbBG1/GvrQd/aqPVifkcvLynRlabLr6H6I=;
 b=C3i/YDqV51Ai5A6VSt7euE5oMnFvXnz2vL6ciae8RI6IQ6E6ojqE57ahVeQGNbfGd/
 oGF5z2dIYASiHBIJsqFYueg6ILTY3BuWPetbTVQE5dswv6FeJenNLoITR5ZvIHQvgxl5
 uEzfbJ9ICqq511cHhlcuvA8C8My0ANjjv8aLu0VjW5LhNv4+4D/chbXUJ6VI11pff0sg
 f2cVEyHt8mMl/5htNWpNg/J1iYY3LShO/T9gNRiyvKsqz3/u10KAMsi5qKqCLVVuhOqc
 a8u/k12ftDeiexuvvimis2aSp2O+jg5S3iVX3VNO2YuAN/9iPLytYezIzmph4Pv41zad
 nfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=c7Lpp+LHsXbBG1/GvrQd/aqPVifkcvLynRlabLr6H6I=;
 b=JvWYLhziGUJqVJs+FsqJ8ceHt6gFmSuX6D3eeU/7i0MZIXZumtAeyxLS8YMYwSNLbp
 OkmuTcamLQOmnoGtLgD1yYiZ9cSJgRVc0UHyHbUtO980Lqwmt/TSuVygZNXp3QhgoXaz
 7viQ1gGL7LT4ynjHELs0PsB1M9NX61Y1TNpMKry5aySgL2Fg0wTmN7TAY3ArlXeMZoei
 /DlgoStzJQjIb5NycHndkFmS5+DgtqBsNg+fPtSmxdgHAErssEjUx0xUuguiFws59nlf
 RIqBnXp0fbXnN+noGTkHkNuw95JDSYHDv4nE4sVtp3qj2uTM4/ixTij5+M8dzTG4byiJ
 jvPg==
X-Gm-Message-State: APjAAAWvPCFvrY2n+GewppRL+/aoiGX4c5zY2e1l8k2B+xKWo6G44F8K
 5rTfuBiceFKYOYrUVos+kmBKAcpoWAwtEZwkcYMyrN6ZZ7o=
X-Google-Smtp-Source: APXvYqyzz6bBC9rABIXknE+GfY3BHAdJAzMopGGgQsZF2GWfCXnziZQfBUvrF5Lv8SuSzUAdZTVNInmViMPk9PLpXcw=
X-Received: by 2002:a50:c28a:: with SMTP id o10mr6477366edf.182.1564737570473; 
 Fri, 02 Aug 2019 02:19:30 -0700 (PDT)
MIME-Version: 1.0
References: <4097a05e.5117.16c4b315e20.Coremail.zhang_uestc1@163.com>
 <21482bdd.7ce5.16c511323ae.Coremail.zhang_uestc1@163.com>
In-Reply-To: <21482bdd.7ce5.16c511323ae.Coremail.zhang_uestc1@163.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 2 Aug 2019 11:19:19 +0200
Message-ID: <CAEaD8JNBrW3VyBhEuiOOaEmcZkfGQqCTwtJ-wOVHYQykvaQf1A@mail.gmail.com>
Subject: Re: Can the grub2.02 improve the limit of initrd size in 64-bit
 system?
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000e0e00058f1edbee"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::52c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Aug 2019 09:19:34 -0000

--0000000000000e0e00058f1edbee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 2 =D0=B0=D0=B2=D0=B3. 2019 =D0=B3., 08:45 Zhang <zhang_uestc1=
@163.com>:

>
>
> Yes,I want to an initrd  as big as possible on  the service where ram siz=
e
> is large. Maybe the initrd can include files > 1GB.
>
> I am sorry that I have a mistake.The right is as follows:
> x86_64:
>
> *It seems good for initrd size between 0x37feffff-0x7fffffff=EF=BC=882GB=
=EF=BC=89.But the grub **seems it is against that.*
>
>
This is still not a usecase. You can't ask people to invest resources into
implementing something without having at least a usecase.

--0000000000000e0e00058f1edbee
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">=D0=BF=D1=82, 2 =D0=B0=D0=B2=D0=B3. 2019 =D0=B3., 08:4=
5 Zhang &lt;<a href=3D"mailto:zhang_uestc1@163.com">zhang_uestc1@163.com</a=
>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8e=
x;border-left:1px #ccc solid;padding-left:1ex"><div style=3D"line-height:1.=
7;color:#000000;font-size:14px;font-family:Arial"><br> <blockquote id=3D"m_=
6894823158783731717isReplyContent" style=3D"PADDING-LEFT:1ex;MARGIN:0px 0px=
 0px 0.8ex;BORDER-LEFT:#ccc 1px solid"><div style=3D"line-height:1.7;color:=
#000000;font-size:14px;font-family:Arial"><div><br></div><div>Yes,I want to=
 an initrd=C2=A0 as big as possible on=C2=A0 the service where ram size is =
large. Maybe the initrd can include files &gt; 1GB.</div><div><br></div><di=
v>I am sorry that I have a mistake.The right is as follows:</div><div>x86_6=
4:</div><div><pre><i>It seems good for initrd size between 0x37feffff-0x7ff=
fffff=EF=BC=882GB=EF=BC=89.But the grub </i>
<i>seems it is against that.</i></pre></div></div></blockquote></div></bloc=
kquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">This is st=
ill not a usecase. You can&#39;t ask people to invest resources into implem=
enting something without having at least a usecase.</div></div>

--0000000000000e0e00058f1edbee--

