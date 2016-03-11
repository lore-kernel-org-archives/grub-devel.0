Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aePIM-0005i8-N0
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 10:48:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePIF-0005fS-Bv
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:48:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePIE-0005VA-8o
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:47:59 -0500
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:34298)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePIE-0005Ud-0t
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:47:58 -0500
Received: by mail-wm0-x22b.google.com with SMTP id p65so23207796wmp.1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 07:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=7BWNoQt8tIQZdizbXDfMZ7ETc/71SIcxRsOCyg6Ihic=;
	b=1ALzE08JvVmYCKonTuR6XMnQVo32M9M32oMT0DIv/2xPmYdLlIYbTitq4TQyTWEFPp
	71guZ/mAoLvlf5JAvXDuRKSp8IivNPesKs5jaOb0E+G1MpocmVNeeuSZxQ9xGo6NaQ7k
	KclrzEDIi3dwryHYGaqthDm6hLOCKnrUX99xaPi3nNSDhHyqsL44KdZjLJYMLFTwpIed
	TyPfLHrm64lrackcimMxMYEWpNY5YxY9I+F8USHAdGM8+oJ96t0Dmt+RVPAl/uGNBJxn
	2FPXAD2a4rS40fshGycuUWzpk4+trABPYmMhWeRxvF/v6tHPh9Ct0emxpq24J1Vz+2wo
	qi1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=7BWNoQt8tIQZdizbXDfMZ7ETc/71SIcxRsOCyg6Ihic=;
	b=M6U9LlUo198KDKmeXF+b50S3Wwh7ehRfXKSvakzKOrpoLsYmS/H7hoyfhvoQx2EC1j
	BMTfHLPnNUyGEcqXa9pEMRUvSX9aL36XRqgpeV/fB15uw/u1TdKO4RjyJLidjNckwM37
	fwXw1VyVKSjNFGN/z+FKyyF/u8fxGPsWISk66Mw2QRPCDOiWUEt7mX2B9CD4uXNOd015
	JqDpS0jm681rxF8Ek/TOiq5S2IEeDCu9+i+pSwavzwDT2mGf48MR57hEFuJ2jYSsMZ5m
	4Ab3LiLBMpVDo/kCuegKcGKea6ZEOjwPKS6uTpI9LOOKtd65BolSyuVROyZCee2hvBoi
	/w+Q==
X-Gm-Message-State: AD7BkJJgxII+SOz+9Xl3id1x1oStnYaFcdaXMU9HMpJD42ZPeAvPjZc8NhA9kijtrIg9+/F1TYrJx+xUFuVUKw==
MIME-Version: 1.0
X-Received: by 10.194.121.136 with SMTP id lk8mr11489691wjb.92.1457711277260; 
	Fri, 11 Mar 2016 07:47:57 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 07:47:57 -0800 (PST)
In-Reply-To: <20160309105243.GM3500@olila.local.net-space.pl>
References: <56D84E75.8000405@suse.com>
	<20160309105243.GM3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 16:47:57 +0100
Message-ID: <CAEaD8JNjQkBObD4Nk39=M6=oFYc=wusW4F1nqYrxaCLHK0hD9Q@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=089e01227f42ddca95052dc7da16
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
Cc: Juergen Gross <jgross@suse.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 11 Mar 2016 15:48:05 -0000

--089e01227f42ddca95052dc7da16
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 9, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Thu, Mar 03, 2016 at 03:47:17PM +0100, Juergen Gross wrote:
> > Hi Vladimir,
> >
> > would it be possible to get "grub-xen: support booting huge pv-domains"
> > (http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00071.html)
> > patch series into grub2 2.02?
>
> Andrei, Vladimir, what do you think about that?
>
Can you help us estimate the impact of those changes? What is the current
limit and what is the new limit? How common are the configurations between
old and new limit?

>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--089e01227f42ddca95052dc7da16
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 9, 2016, Daniel Kiper &lt;<a href=3D"mailto:dan=
iel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">On Thu, Mar 03, 2016 at 03:47:17PM +0100, Juergen Gross=
 wrote:<br>
&gt; Hi Vladimir,<br>
&gt;<br>
&gt; would it be possible to get &quot;grub-xen: support booting huge pv-do=
mains&quot;<br>
&gt; (<a href=3D"http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00=
071.html" target=3D"_blank">http://lists.gnu.org/archive/html/grub-devel/20=
16-03/msg00071.html</a>)<br>
&gt; patch series into grub2 2.02?<br>
<br>
Andrei, Vladimir, what do you think about that?<br></blockquote><div>Can yo=
u help us estimate the impact of those changes? What is the current limit a=
nd what is the new limit? How common are the configurations between old and=
 new limit?=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--089e01227f42ddca95052dc7da16--

