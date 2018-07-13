Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdzLd-0000Te-Mi
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2018 10:47:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38090)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fdzLb-0000SN-29
	for grub-devel@gnu.org; Fri, 13 Jul 2018 10:47:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fdzLZ-000400-Sb
	for grub-devel@gnu.org; Fri, 13 Jul 2018 10:47:03 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:50354)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fdzLZ-0003zk-JE
	for grub-devel@gnu.org; Fri, 13 Jul 2018 10:47:01 -0400
Received: by mail-wm0-x241.google.com with SMTP id v25-v6so9109842wmc.0
	for <grub-devel@gnu.org>; Fri, 13 Jul 2018 07:47:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=hSSoBe0dLSU44zUGsMCA7LiuRzw6LqtrBZXSfkJRXJo=;
	b=RIXBwAYs2WVQonz+wRa7hMiFZ5S4p3W91/vUAQF22r5FuzQbkRG/z5v4jLyFrksGhc
	fqDlYP2zjIctgHKFMLwFNVsuPucFDPDqPGSbzHUuGIFvK/XWbE2st/JYBUw4HnG2tDw8
	/C1JHME6Elq/6b6Pr8ZHENmJ4KCSZULHJrXFk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=hSSoBe0dLSU44zUGsMCA7LiuRzw6LqtrBZXSfkJRXJo=;
	b=JJrJpC50qTv70OLjsYOSxRjt79nc5q6BGa7CobhhJlKFGhJrFmkSz+anvSmiOWYo6+
	F+so+Cuwz+WkIFa5Am5HC4FL9332H4pJRpVfkBzrRetBujJWkRPJ798q5r5t1xsRafkm
	FK8FK0a8C0r0fUMhNSxIXB4tCLqgDEZgqLIeqIS2hYxsPNXDg9Pz1PqA8pKxBM1owDGR
	tAecKwQezhRn9yp+bDfM/mG3gT+82y+G6hnhS+UnNTdXZu3FZriVkVoqEv1WB8OECPdW
	qF4M9/0h+/iXNTTNusiuk0N6Xorhv7oqF88kwm3NuNuEKh/qdhITBd+2NjDHVDrL48pr
	ex+A==
X-Gm-Message-State: AOUpUlHFrMQuXQDjgKCF610al4XVnjKFYXbFBPrZ3gQvRww/noLJcijs
	QwCGhDNI58ILYpZIPeLHj0GZiQ==
X-Google-Smtp-Source: AAOMgpdKuSQ+qQcap++VwmzBzZzUbyFISXIruR3NaxEQgL2m476wIfDtqOQy1FZ673QyfmDhZw3rSw==
X-Received: by 2002:a1c:8a04:: with SMTP id
	m4-v6mr4041294wmd.137.1531493220468; 
	Fri, 13 Jul 2018 07:47:00 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	x124-v6sm7767967wmg.38.2018.07.13.07.46.58
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 13 Jul 2018 07:46:58 -0700 (PDT)
Date: Fri, 13 Jul 2018 15:46:57 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180713144657.hxcluubca6gvdrbc@bivouac.eciton.net>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
	<20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
	<20180712114436.GU26572@olila.local.net-space.pl>
	<20180712115249.4pm6m2orcyv4htcg@bivouac.eciton.net>
	<20180713112708.GY26572@olila.local.net-space.pl>
	<20180713125352.d7yyhgjuws5mgsok@bivouac.eciton.net>
	<20180713135938.GC26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180713135938.GC26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Fri, 13 Jul 2018 14:47:04 -0000

On Fri, Jul 13, 2018 at 03:59:38PM +0200, Daniel Kiper wrote:
> On Fri, Jul 13, 2018 at 01:53:52PM +0100, Leif Lindholm wrote:
> > On Fri, Jul 13, 2018 at 01:27:08PM +0200, Daniel Kiper wrote:
> > > > > > (i386_)ieee1275 implements its own grub_reboot(), so that should be
> > > > > > fine. (This does mean that i386_ieee1275 may currently be unable to
> > > > > > load the reboot module on master.)
> > > > >
> > > > > Hmmm... So, it looks that your solution is safer. Then
> > > > >
> > > > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > > >
> > > > > If there are no objections I will apply this in a week or so.
> > > >
> > > > In that case, I think it may be worth extending the test to
> > > >
> > > > #if !defined (GRUB_MACHINE_EFI) && !defined (GRUB_MACHINE_IEEE1275)
> > > >
> > > > I had not noticed that bit when I sent the original patch.
> > > >
> > > > But this is theorising based on looking at source code without
> > > > testing.
> > >
> > > Do you think about lib/ieee1275/reboot.c? It is used on PowerPC and SPARC only.
> > > So, It seems to me that we do not need "!defined (GRUB_MACHINE_IEEE1275)" here.
> >
> > Oh, right.
> >
> > Then I think we still have a problem with I386_IEEE1275, but am less
> > sure how to deal with it.
> 
> I have just build the i386-ieee1275 platform. It looks that the platform
> uses standard i386 reboot mechanism. So, I would put #ifndef GRUB_MACHINE_EFI
> like it was in original patch.

Yes, you are correct. This is handled (as you said) by i386_ieee1275
not including lib/ieee1275/reboot.c.

And indeed, since these are both in the reboot module (which I had
somehow managed to miss), it would have triggered a build-time fault
if it had been an issue.

Apologies for the noise.

/
    Leif

