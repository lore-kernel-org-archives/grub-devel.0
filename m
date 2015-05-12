Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ys5rJ-0005Al-Eu
	for mharc-grub-devel@gnu.org; Tue, 12 May 2015 04:48:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57607)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ys5rG-0005AZ-S5
	for grub-devel@gnu.org; Tue, 12 May 2015 04:48:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ys5rF-0002jO-RR
	for grub-devel@gnu.org; Tue, 12 May 2015 04:48:10 -0400
Received: from mail-wi0-x22c.google.com ([2a00:1450:400c:c05::22c]:37695)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Ys5rF-0002il-KL
	for grub-devel@gnu.org; Tue, 12 May 2015 04:48:09 -0400
Received: by widdi4 with SMTP id di4so4909799wid.0
	for <grub-devel@gnu.org>; Tue, 12 May 2015 01:48:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Y7ThLkgQJ7JnS8uHM1ibDk3+r2JCwTWqeASNiF4FEm8=;
	b=FnfFCtcYv6oCl9cwzsfKHa9JoAmfKFoJOWlIMZcwJJiI9fXjm1h2MlNhYjFDL1Q5hL
	nNI/CJNPcw0WUFPl5VMHwZk2CciSPcQNnvfsX9N+60kEmv8/nCJeIcd9QN3oG/4ygNFa
	RLL3r7rg1DWD8qVnAHtI9AiRY/lR7lcWte554ymMuVgJUrQ7MGFs/uYgxGNtPnhVGoSc
	NzisjdewBQrHBqp6qOp7/6phYFyVOHapmkLp4sS0ITOMX5g3d3uAdPvQHJXQkPPoyU9X
	Lfm0zO0NzH772K91uVMwPkKHmsQ1pOAoqFPYDb4mM6dO+dRahlzj2jKdbpm3kMhLQZht
	3qdQ==
MIME-Version: 1.0
X-Received: by 10.180.77.170 with SMTP id t10mr3179391wiw.5.1431420488978;
	Tue, 12 May 2015 01:48:08 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Tue, 12 May 2015 01:48:08 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Tue, 12 May 2015 01:48:08 -0700 (PDT)
In-Reply-To: <20150512080612.GB9239@aepfle.de>
References: <20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<20150511121554.GA3180@aepfle.de>
	<20150511195314.0b9ae949@opensuse.site>
	<20150511170809.GA28276@aepfle.de>
	<CAEaD8JPB+S39RduXVv-bRhbDOnkhrx-h5cdJDDUL7ApMp9Tumw@mail.gmail.com>
	<20150512080612.GB9239@aepfle.de>
Date: Tue, 12 May 2015 10:48:08 +0200
Message-ID: <CAEaD8JOwy89mBEdXeOYcF0vo4ZJW-zezk9wWbddTwOtt7rgCXQ@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043d6765c5146e0515de8d91
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22c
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
X-List-Received-Date: Tue, 12 May 2015 08:48:12 -0000

--f46d043d6765c5146e0515de8d91
Content-Type: text/plain; charset=UTF-8

On May 12, 2015 10:06 AM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
> > On May 11, 2015 7:08 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > > And regarding $debug itself, with my change its set very early before
> > > any script runs. Perhaps that is useful to debug early issues.
> > >
> > Even if it is, it shouldn't be a side effect of bad design
>
> This does not answer the question when debug=X is supposed to be
> activated.
>
Which is a different problem
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d043d6765c5146e0515de8d91
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 12, 2015 10:06 AM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt; On May 11, 2015 7:08 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt; And regarding $debug itself, with my change its set very early before<br>
&gt; &gt; &gt; any script runs. Perhaps that is useful to debug early issues.<br>
&gt; &gt; &gt;<br>
&gt; &gt; Even if it is, it shouldn&#39;t be a side effect of bad design<br>
&gt;<br>
&gt; This does not answer the question when debug=X is supposed to be<br>
&gt; activated.<br>
&gt;<br>
Which is a different problem<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d043d6765c5146e0515de8d91--

