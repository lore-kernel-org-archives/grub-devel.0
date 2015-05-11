Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrlpU-0000jR-I6
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:25:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38732)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlpR-0000io-6Y
	for grub-devel@gnu.org; Mon, 11 May 2015 07:24:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlpM-00079L-SY
	for grub-devel@gnu.org; Mon, 11 May 2015 07:24:57 -0400
Received: from mail-wg0-x229.google.com ([2a00:1450:400c:c00::229]:36021)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlpM-00079D-Mr
	for grub-devel@gnu.org; Mon, 11 May 2015 07:24:52 -0400
Received: by wgiu9 with SMTP id u9so124953401wgi.3
	for <grub-devel@gnu.org>; Mon, 11 May 2015 04:24:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=I5VpU4Q1hSpxZjjv5w8gRZk//6+cCk+e5f7bTjQQTNE=;
	b=SOyI6lpW3zClGdj+CuXNmxT2RGqETNKgnMYSiVQlAG+pik7CGh5FModPhv/jbnhZl9
	MtGoKS9MGLs+hM4ww2qZSPSsooZNe4xPfMexyc78WlWlQ2VWMLlqy2Mp6KwwUovXBuBI
	9r910UtJleToMhFfzl92+NhlFOfai2wt7Nz6AZK0jDETIXxOScjcvV5oqtsAW1FgxSMT
	skmcu1zisalTJRd8upD8hNW+8CsvsO7TB3ypfW4xF9sXW3RJIawkSYF+zgzPL1KS/068
	FP/NJyL/vvva70hQXT7SINGhdT8Xc7XI27Hf2gmGkGl0daVmxZe2dXK9ZokL3jCAleJg
	v7Wg==
MIME-Version: 1.0
X-Received: by 10.194.77.205 with SMTP id u13mr19111129wjw.48.1431343492140;
	Mon, 11 May 2015 04:24:52 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:24:52 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:24:52 -0700 (PDT)
In-Reply-To: <20150511110143.GA3595@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
Date: Mon, 11 May 2015 13:24:52 +0200
Message-ID: <CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcedb66692570515cca0f2
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::229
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
X-List-Received-Date: Mon, 11 May 2015 11:24:58 -0000

--047d7bfcedb66692570515cca0f2
Content-Type: text/plain; charset=UTF-8

On May 11, 2015 1:23 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
> > Do you really own all those installs to be able to speak on behalf of
all of
> > them?
>
> Since there is zero upstream support for anything regarding grub xen
> distros are forced to provide their own grub-xen binary for dom0. This
> includes at least some script to do something useful within the very
> first grub-xen. So in this sense its up to whoever creates such dom0
> binary to handle variables as needed, and document the implemented
> features.
>
And your point is?
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bfcedb66692570515cca0f2
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 11, 2015 1:23 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt; Do you really own all those installs to be able to speak on behalf of all of<br>
&gt; &gt; them?<br>
&gt;<br>
&gt; Since there is zero upstream support for anything regarding grub xen<br>
&gt; distros are forced to provide their own grub-xen binary for dom0. This<br>
&gt; includes at least some script to do something useful within the very<br>
&gt; first grub-xen. So in this sense its up to whoever creates such dom0<br>
&gt; binary to handle variables as needed, and document the implemented<br>
&gt; features.<br>
&gt;<br>
And your point is?<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bfcedb66692570515cca0f2--

