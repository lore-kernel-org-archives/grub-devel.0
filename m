Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnGkA-0001Vk-ER
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 14:57:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnGk8-0001VA-4g
	for grub-devel@gnu.org; Mon, 14 Sep 2009 14:57:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnGk3-0001Ti-BI
	for grub-devel@gnu.org; Mon, 14 Sep 2009 14:57:39 -0400
Received: from [199.232.76.173] (port=59229 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnGk3-0001Tc-7t
	for grub-devel@gnu.org; Mon, 14 Sep 2009 14:57:35 -0400
Received: from mail-yw0-f190.google.com ([209.85.211.190]:40199)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <btrotter@gmail.com>) id 1MnGk2-0008LA-QA
	for grub-devel@gnu.org; Mon, 14 Sep 2009 14:57:34 -0400
Received: by ywh28 with SMTP id 28so4961026ywh.15
	for <grub-devel@gnu.org>; Mon, 14 Sep 2009 11:57:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=/zpG7P9XJv+l/22UB98eubnyfyRdvpvsDeMoRhcfTxU=;
	b=Q21dfQv0IJbEvqt2oafBP3Z3ohE5HqwURHes5gqFjQGDFm6/szkvr/QGMCRVlj7fS1
	T6bBOSd3QAsbhne/qjmeteylb9AO1N5LdT4ODKBAN7IMDxkT6FuHxz2EQxvb3rnkYQci
	3lSEP+4c9po+sfRGG4ZtvK8l6tMPg6rgiaGb0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Hr7u1Ab9clfpSewA3G/5eyNNvDiDj47Ikr+Lv6jNAue3/P7jhz+hR+4/1EFnt3rf75
	azPRRUfXhWaP8rR3L/RV+7DC9/rZJYMPiDaWuKTsiQjtQJdVA4hvgZ9yRDRosgidHy/y
	AqzrmUypOZcO+9QiHBMMEo4RqWpQBsZg/JmFo=
MIME-Version: 1.0
Received: by 10.150.210.8 with SMTP id i8mr10613394ybg.41.1252954653454; Mon, 
	14 Sep 2009 11:57:33 -0700 (PDT)
In-Reply-To: <20090914153226.GA25403@thorin>
References: <1252505468.2998.16.camel@fz.local>
	<alpine.GSO.2.00.0909091240010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<a5d587fb0909100539n4483c76eh110741add9f39f13@mail.gmail.com>
	<1252587711.2908.38.camel@fz.local>
	<alpine.GSO.2.00.0909101417010.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090911131709.GC7959@thorin>
	<alpine.GSO.2.00.0909111404510.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090912125452.GB11249@thorin>
	<alpine.GSO.2.00.0909131353150.13483@oretfbsg.Jrfg.Fha.PBZ>
	<20090914153226.GA25403@thorin>
Date: Tue, 15 Sep 2009 04:27:33 +0930
Message-ID: <b1ebdcad0909141157p5d4fb743o14b807f56b35b3d8@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: About firmware facilities
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Sep 2009 18:57:40 -0000

Hi,

On Tue, Sep 15, 2009 at 1:02 AM, Robert Millan <rmh@aybabtu.com> wrote:
> Well, you have the freedom to disagree with anything we do and bring your
> customized GRUB to a different direction :-)
>
> Anyhow, my priority for GRUB is strong driver-based support.  We could recruit
> someone to develop the framework in next year's GSoC (unless somebody steps
> in, of course).

Why stop there?

If proprietory ethernet ROMs aren't good enough, then what about
proprietory SCSI ROMs, and proprietory firmware/BIOS?

Surely a boot manager wouldn't be a good manager if it didn't include
it's own replacements for all of these things; and perhaps it should
also include it's own replacement for proprietory OS's too...

Why are you worrying about such silly things when the multi-boot
specification (which actually is relevant) is still severely borked?

>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."

Sigh. I think I understand now - lack of logical thinking leads to
lack of rational behavior.

"Our data belongs to us. We will decide when (and how) other people
may access our data (potentially including allowing them to lease it
under terms and conditions that include DRM, if they agree to these
terms and conditions)"


Cheers,

Brendan


