Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e2cCe-0005t1-65
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2017 08:03:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53784)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1e2cCW-0005rW-O4
	for grub-devel@gnu.org; Thu, 12 Oct 2017 08:03:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1e2cCV-0003fZ-LD
	for grub-devel@gnu.org; Thu, 12 Oct 2017 08:02:56 -0400
Received: from mail-ua0-x242.google.com ([2607:f8b0:400c:c08::242]:48939)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1e2cCV-0003f5-G4
	for grub-devel@gnu.org; Thu, 12 Oct 2017 08:02:55 -0400
Received: by mail-ua0-x242.google.com with SMTP id z4so2862198uaz.5
	for <grub-devel@gnu.org>; Thu, 12 Oct 2017 05:02:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=c1SmiEnJ7/PrT/FKsuzBkRWdbw9ZrwNS3BR8Cs1hOkg=;
	b=Y3qg2KX/760FkmD1AdUJ7AkZzdPvFm8c7abuozGJok8LOyMhtC6Y7//4TrCNFF6DXl
	KQYkz4h/dDYLqPRvJdwzL/GlOpStzRz+iEjaa9Vl++MKY7VF5MKS4NCnZWWZEm1ZnL9N
	IRIc389g23b5t4BICJU4qqb92sm7YNJJEPwoMWQxFjHl5RHnH1gN/78S2xflamRz4TRo
	ijLC+5VoshwkLFP+eS5CbXei52uaWTfzbjgrWkEyMf9oYPNd4tmo9OOBtwmhW+l4F76P
	FAbT4zNF3mnEtSK8SG+wlvrPcREwPEEMjKMzU4TRdqjBNey/yzsx5Hbg+95+bkdSwbbF
	kZDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=c1SmiEnJ7/PrT/FKsuzBkRWdbw9ZrwNS3BR8Cs1hOkg=;
	b=anQSOd5SfJwm4jvP1ydxGsLOCrmId1XBZTCy2g9knaL0PRNeQpuLsjqpkIVO2PLmDK
	JCKL+W2WNy8JxoH3hldmGOypTScuUw9XNkrCq2G7EKuCermCULJOxibcbs8rFHPeE1aK
	ZgusE2wv44b3UFDjR/9gJ4hRKgc8hQPYgRcRm2GzsyhcvsSUIFwpmFXsXw7ElrWUpcUS
	jOKO+iphspNB+FKl4mhwOhmcipsTJY5XiC+LnkzdbwMJG79StnZVhFNITWoWxhBmG13M
	gMGUmRU9t6QczpdXx6dKnqaXzKjQOQ9FZvFR2eHGRtB+wxeyQUFBB5BTUVFyjlyoe2cE
	bKLA==
X-Gm-Message-State: AMCzsaUtTdkK8WwchyLTsSeoU7RYGTrWRbMna6o/zUe8kje+UX87XQ7N
	+xUcGOPiqMxS/dE58ZfTgxjurRbPhMX18RbLoDM=
X-Google-Smtp-Source: AOwi7QBFGVMmhmHZW5gPcxtKtdAY3v5CQv1wgZXCZl3El0RbGn6QHLrznYn4qdvk3hSP7hS+CWv+gxRsukg5tKigZ3E=
X-Received: by 10.176.4.71 with SMTP id 65mr51286uav.82.1507809773389; Thu, 12
	Oct 2017 05:02:53 -0700 (PDT)
MIME-Version: 1.0
References: <1494552324-191766-1-git-send-email-eric.snowberg@oracle.com>
	<20171006140421.GA2075@router-fw-old.local.net-space.pl>
	<D294366A-E686-44C1-9BAB-C36E18EE6245@oracle.com>
	<20171009115742.GA1111@router-fw-old.local.net-space.pl>
	<EDBF8C77-00EF-4F3D-B142-A6E976B7DB53@oracle.com>
	<20171012120030.GA3950@router-fw-old.local.net-space.pl>
In-Reply-To: <20171012120030.GA3950@router-fw-old.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 12 Oct 2017 12:02:42 +0000
Message-ID: <CAEaD8JMvKMTpm6k8vM3e9ZU=-g7WnAJE9PWL8tiKC2jaLZQe4w@mail.gmail.com>
Subject: Re: [PATCH v2] sparc64: Add blocklist GPT support for SPARC
To: Daniel Kiper <dkiper@net-space.pl>, eric.snowberg@oracle.com
Cc: daniel.kiper@oracle.com, grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a114d7ddeee8d85055b585172"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::242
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
X-List-Received-Date: Thu, 12 Oct 2017 12:03:03 -0000

--001a114d7ddeee8d85055b585172
Content-Type: text/plain; charset="UTF-8"

On Thu, Oct 12, 2017, 14:00 Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Oct 09, 2017 at 08:42:04AM -0600, Eric Snowberg wrote:
> > > On Oct 9, 2017, at 5:57 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> > > On Fri, Oct 06, 2017 at 02:58:30PM -0600, Eric Snowberg wrote:
> > >>> On Oct 6, 2017, at 8:04 AM, Daniel Kiper <dkiper@net-space.pl>
> wrote:
> > >>> On Thu, May 11, 2017 at 06:25:24PM -0700, Eric Snowberg wrote:
> > >>>> Add block-list GPT support for SPARC.  The OBP "load" and "boot"
> methods
> > >>>> are partition aware and neither command can see the partition
> table. Also
> > >>>> neither command can address the entire physical disk. When the
> install
> > >>>> happens, grub generates the block-list entries based on the
> beginning of the
> > >>>> physical disk, not the beginning of the parition. This patch fixes
> the
> > >>>> block-list entries so they match what OBP expects during boot for a
> GPT
> > >>>> disk.
> > >>>>
> > >>>> T5 and above now supports GPT as well as VTOC.
> > >>>>
> > >>>> This patch has been tested on T5-2 and newer SPARC systems.
> > >>>>
> > >>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> > >>>> ---
> > >>>> Changes in v2:
> > >>>> Do all GPT offset calculations in setup
> > >>>> ---
> > >>>> util/setup.c |   26 +++++++++++++++++++++++---
> > >>>> 1 files changed, 23 insertions(+), 3 deletions(-)
> > >>>>
> > >>>> diff --git a/util/setup.c b/util/setup.c
> > >>>> index 8aa5a39..8036307 100644
> > >>>> --- a/util/setup.c
> > >>>> +++ b/util/setup.c
> > >>>> @@ -138,6 +138,9 @@ struct blocklists
> > >>>> #ifdef GRUB_SETUP_BIOS
> > >>>>  grub_uint16_t current_segment;
> > >>>> #endif
> > >>>> +#ifdef GRUB_SETUP_SPARC64
> > >>>> +  grub_uint64_t gpt_offset;
> > >>>> +#endif
> > >>>
> > >>> This does not seem to be used below???
> > >>
> > >> After looking into this further, I don???t see a problem...
> > >
> > > Sorry, it is a problem. It declares the gpt_offset variable here???
> >
> > No, it is not declaring a variable here.  It is adding a member
> > to a structure, the same way x86 does with current_segment.
>
> Ugh... Sorry, you are right. Patch is formated in a bit unfortunate way
> and I have to look at original file to spot it. So, in this situation LGTM.
> If there are no objections then I will apply it in a week or so.
>
I'd like to review this particular patch first

>
> Daniel
>

--001a114d7ddeee8d85055b585172
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Oct 12, 2017, 1=
4:00 Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-spa=
ce.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, Oct 09=
, 2017 at 08:42:04AM -0600, Eric Snowberg wrote:<br>
&gt; &gt; On Oct 9, 2017, at 5:57 AM, Daniel Kiper &lt;<a href=3D"mailto:dk=
iper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt; &gt; On Fri, Oct 06, 2017 at 02:58:30PM -0600, Eric Snowberg wrote:<br=
>
&gt; &gt;&gt;&gt; On Oct 6, 2017, at 8:04 AM, Daniel Kiper &lt;<a href=3D"m=
ailto:dkiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wr=
ote:<br>
&gt; &gt;&gt;&gt; On Thu, May 11, 2017 at 06:25:24PM -0700, Eric Snowberg w=
rote:<br>
&gt; &gt;&gt;&gt;&gt; Add block-list GPT support for SPARC.=C2=A0 The OBP &=
quot;load&quot; and &quot;boot&quot; methods<br>
&gt; &gt;&gt;&gt;&gt; are partition aware and neither command can see the p=
artition table. Also<br>
&gt; &gt;&gt;&gt;&gt; neither command can address the entire physical disk.=
 When the install<br>
&gt; &gt;&gt;&gt;&gt; happens, grub generates the block-list entries based =
on the beginning of the<br>
&gt; &gt;&gt;&gt;&gt; physical disk, not the beginning of the parition. Thi=
s patch fixes the<br>
&gt; &gt;&gt;&gt;&gt; block-list entries so they match what OBP expects dur=
ing boot for a GPT<br>
&gt; &gt;&gt;&gt;&gt; disk.<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; T5 and above now supports GPT as well as VTOC.<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; This patch has been tested on T5-2 and newer SPARC sy=
stems.<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:er=
ic.snowberg@oracle.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<=
br>
&gt; &gt;&gt;&gt;&gt; ---<br>
&gt; &gt;&gt;&gt;&gt; Changes in v2:<br>
&gt; &gt;&gt;&gt;&gt; Do all GPT offset calculations in setup<br>
&gt; &gt;&gt;&gt;&gt; ---<br>
&gt; &gt;&gt;&gt;&gt; util/setup.c |=C2=A0 =C2=A026 +++++++++++++++++++++++=
---<br>
&gt; &gt;&gt;&gt;&gt; 1 files changed, 23 insertions(+), 3 deletions(-)<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; diff --git a/util/setup.c b/util/setup.c<br>
&gt; &gt;&gt;&gt;&gt; index 8aa5a39..8036307 100644<br>
&gt; &gt;&gt;&gt;&gt; --- a/util/setup.c<br>
&gt; &gt;&gt;&gt;&gt; +++ b/util/setup.c<br>
&gt; &gt;&gt;&gt;&gt; @@ -138,6 +138,9 @@ struct blocklists<br>
&gt; &gt;&gt;&gt;&gt; #ifdef GRUB_SETUP_BIOS<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 grub_uint16_t current_segment;<br>
&gt; &gt;&gt;&gt;&gt; #endif<br>
&gt; &gt;&gt;&gt;&gt; +#ifdef GRUB_SETUP_SPARC64<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 grub_uint64_t gpt_offset;<br>
&gt; &gt;&gt;&gt;&gt; +#endif<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; This does not seem to be used below???<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; After looking into this further, I don???t see a problem...<b=
r>
&gt; &gt;<br>
&gt; &gt; Sorry, it is a problem. It declares the gpt_offset variable here?=
??<br>
&gt;<br>
&gt; No, it is not declaring a variable here.=C2=A0 It is adding a member<b=
r>
&gt; to a structure, the same way x86 does with current_segment.<br>
<br>
Ugh... Sorry, you are right. Patch is formated in a bit unfortunate way<br>
and I have to look at original file to spot it. So, in this situation LGTM.=
<br>
If there are no objections then I will apply it in a week or so.<br></block=
quote></div><div>I&#39;d like to review this particular patch first</div><d=
iv class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
</blockquote></div>

--001a114d7ddeee8d85055b585172--

