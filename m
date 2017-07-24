Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dZbOs-0006pU-8r
	for mharc-grub-devel@gnu.org; Mon, 24 Jul 2017 07:19:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55888)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dZbOo-0006og-2a
	for grub-devel@gnu.org; Mon, 24 Jul 2017 07:19:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dZbOn-0006CH-5P
	for grub-devel@gnu.org; Mon, 24 Jul 2017 07:19:42 -0400
Received: from mail-yw0-x22c.google.com ([2607:f8b0:4002:c05::22c]:33756)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dZbOn-0006C4-0T
	for grub-devel@gnu.org; Mon, 24 Jul 2017 07:19:41 -0400
Received: by mail-yw0-x22c.google.com with SMTP id x125so46663679ywa.0
	for <grub-devel@gnu.org>; Mon, 24 Jul 2017 04:19:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=w6XGUTh+Uo//Xf+DE9Qcfap0454nSVWPAbYb1YT22vw=;
	b=cpgpYphKDyjLxK4yXkX40BwH+Fnk59X6GbDueqfZUubYqUsZ4ro0/nR70guyEK7Jkn
	r7nJYWRtD7k0d2uDvUJ1RtMGuuNBvmSr3D2E/Xsw3L5/EVC0yXmoQR5eJYopYsl+0tBg
	zQ/HP/7S9PzZ2T36Xs/AbVAUJLkW7Eyk2a/Z1C67eF9/wmN6vUwwStBs6BzcTq+cO4+M
	DZ2jV3aFUOfsd4vpquwGyuYk8/TTK2LoBcPNFvq1MUJnUGJyrVZyU0i5nIAALDf/trxd
	m5BBQvABYKvqAPnrN5h3Dwz0rscvVtUgxdkdb6x3xZRiuFqmwSWqtHLToP7anG2GJe9V
	Enyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=w6XGUTh+Uo//Xf+DE9Qcfap0454nSVWPAbYb1YT22vw=;
	b=oPskKss151OHrZFpZmm2pyw2mz7YK7vlmkongbbUMQsRLf95e/CvhfqKkGCwEpnDU6
	AH46s+ynEMxubTb6//DYH3NDwiOvyQhHvxKoysJWBBVVbhVh8VV0CkWI0TcSKVl311SX
	aLXUE4caKX06HA2fc7M84jvKWBRioOe3PCqNT0Qu72pOIMTa529PqtqpqHCrvNq+vWT1
	QqTwvNHZESDoSYOcatA73YUeuCwHUI8VULfEQERlBo4+VDRw5PnJbxcseNayDtv5psbX
	GMkG5b4WNCI81JejPPLdY24C3guCc08LJAgTqCF/NUQs7IkMlCgnn8ZjzaQ6mIRD0AUx
	9fog==
X-Gm-Message-State: AIVw113cvgWy40ewgAgS2q2rLh2AtVBXddUmFCUB3S7LqApF/SH1e34T
	nzlYQNoZsjqIQ0iSHAitABKjSMLScw==
X-Received: by 10.13.212.201 with SMTP id w192mr12778809ywd.100.1500895179894; 
	Mon, 24 Jul 2017 04:19:39 -0700 (PDT)
MIME-Version: 1.0
References: <20170705211957.116885-1-mjg59@google.com>
	<20170705211957.116885-2-mjg59@google.com>
	<CAEaD8JN7B-1WJ-OUaWvVR5jJ0Ng-UxOdid1zt6hHj1y+ZyAf=w@mail.gmail.com>
	<CACdnJuvC4HFvt2afj4rO_3xEOf1jvaY31Ryu3CRSQmvs+02h+w@mail.gmail.com>
In-Reply-To: <CACdnJuvC4HFvt2afj4rO_3xEOf1jvaY31Ryu3CRSQmvs+02h+w@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 24 Jul 2017 11:19:29 +0000
Message-ID: <CAEaD8JN0zuUK5RpUGah_kkOi+-hyiuZ7KcAZ+XavKaK4v4pT=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] Verify commands executed by grub
To: Matthew Garrett <mjg59@google.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a114fc5c40b0e8005550e6482"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22c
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
X-List-Received-Date: Mon, 24 Jul 2017 11:19:43 -0000

--001a114fc5c40b0e8005550e6482
Content-Type: text/plain; charset="UTF-8"

On Sat, Jul 22, 2017, 00:13 Matthew Garrett <mjg59@google.com> wrote:

> On Fri, Jul 21, 2017 at 7:39 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> > This omits all separators. So it considers e.g. ab and a b to be the
> same.
> > Can we have a better array serialization? I.a. following 3 need to be
> > distinguished:
> > ab
> > a b
> > "a b"
>
> It inserts a space after each argv, so I think ab and a b are already
> distinguishable in the output? "a b" isn't, however, and that's
> certainly a problem. I can see a few approaches to this:
>
> 1) Delimit with \0. That makes parsing the result more annoying, but
> avoids any ambiguity.
>
I like this possibility. I'll change string hashing to a byte array hashing
in verifiers API

> 2) Add quotes back in for any arguments that contain spaces
> 3) Do the verification before any parsing. Downside is that we don't
> get any variable expansion, which doesn't really matter for the TPM
> case but might not work for other use cases?
>

--001a114fc5c40b0e8005550e6482
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Jul 22, 2017, 0=
0:13 Matthew Garrett &lt;<a href=3D"mailto:mjg59@google.com">mjg59@google.c=
om</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Fri, Jul 21, 2=
017 at 7:39 AM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt; This omits all separators. So it considers e.g. ab and a b to be the s=
ame.<br>
&gt; Can we have a better array serialization? I.a. following 3 need to be<=
br>
&gt; distinguished:<br>
&gt; ab<br>
&gt; a b<br>
&gt; &quot;a b&quot;<br>
<br>
It inserts a space after each argv, so I think ab and a b are already<br>
distinguishable in the output? &quot;a b&quot; isn&#39;t, however, and that=
&#39;s<br>
certainly a problem. I can see a few approaches to this:<br>
<br>
1) Delimit with \0. That makes parsing the result more annoying, but<br>
avoids any ambiguity.<br></blockquote></div><div>I like this possibility. I=
&#39;ll change string hashing to a byte array hashing in verifiers API</div=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
2) Add quotes back in for any arguments that contain spaces<br>
3) Do the verification before any parsing. Downside is that we don&#39;t<br=
>
get any variable expansion, which doesn&#39;t really matter for the TPM<br>
case but might not work for other use cases?<br>
</blockquote></div>

--001a114fc5c40b0e8005550e6482--

