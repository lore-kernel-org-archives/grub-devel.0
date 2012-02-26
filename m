Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1lTw-0006bl-AB
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 16:18:12 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49112)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lTt-0006Wm-3I
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:18:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lTr-0002pY-PS
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:18:08 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:41615)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1S1lTr-0002pU-KG
	for grub-devel@gnu.org; Sun, 26 Feb 2012 16:18:07 -0500
Received: by obbta7 with SMTP id ta7so5612768obb.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 13:18:06 -0800 (PST)
Received-SPF: pass (google.com: domain of the.ridikulus.rat@gmail.com
	designates 10.182.232.101 as permitted sender)
	client-ip=10.182.232.101; 
Authentication-Results: mr.google.com; spf=pass (google.com: domain of
	the.ridikulus.rat@gmail.com designates 10.182.232.101 as
	permitted sender) smtp.mail=the.ridikulus.rat@gmail.com;
	dkim=pass header.i=the.ridikulus.rat@gmail.com
Received: from mr.google.com ([10.182.232.101])
	by 10.182.232.101 with SMTP id tn5mr4131960obc.12.1330291086631
	(num_hops = 1); Sun, 26 Feb 2012 13:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=HaQ03w+FvAMD1poJ2Dj1K1R4Dbkz5g0DcpwUAtZD4Cw=;
	b=MQkUJSCwehKReEw3I33KxL6MUTgKPzJxYKk7Q/ts/OXqh6wjJd2sZFaDjBtx/i2Jkm
	hI99QlwtvSwS1oFNpRObY1fYJPtReffSpbGVYs7zHHLOaztecanUWY2yUt29PpBzsMIk
	huIEqf7iPoRM2VyMWZgEc1rfcZjHZ9wVxeQ1g=
MIME-Version: 1.0
Received: by 10.182.232.101 with SMTP id tn5mr3686194obc.12.1330291086573;
	Sun, 26 Feb 2012 13:18:06 -0800 (PST)
Received: by 10.182.33.138 with HTTP; Sun, 26 Feb 2012 13:18:06 -0800 (PST)
In-Reply-To: <4F4AA03F.4090504@gmail.com>
References: <1328720102-4914-1-git-send-email-mjg@redhat.com>
	<4F32CE6D.5090703@gmail.com>
	<CAMPnHXy1ySARkN4pPWAkvD5zx3Gcj2V5CnrsiruPo0_rtVnjpg@mail.gmail.com>
	<4F4AA03F.4090504@gmail.com>
Date: Mon, 27 Feb 2012 02:48:06 +0530
Message-ID: <CAMPnHXz59ooZqGOciCPsc99VaVE_jvx5-fqtA2XxBg1S1+as9Q@mail.gmail.com>
Subject: Re: [PATCH V3 1/3] Update the Linux boot protocol
From: Keshav P R <the.ridikulus.rat@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Sun, 26 Feb 2012 21:18:10 -0000

I am asking about 'this' patch (patch 1/3) alone. Not the other two
ones. And the distro package was never updated, it was just a test
build with a bzr snapshot and these patches, given to users willing to
test the code.

- Keshav

On 27/02/2012, Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.co=
m> wrote:
> On 26.02.2012 22:01, Keshav P R wrote:
>> Status of this patch in grub2 v2.00 code freeze?
> I have written what have to be fixed first.
> And one thing: your idea to put into distro a patch which has known
> serious issues that have to be resolved was a very bad one.
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

