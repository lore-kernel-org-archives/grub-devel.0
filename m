Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfYJE-0004mK-MN
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 08:06:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfYJD-0004lH-8B
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:05:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfYJ8-0004fq-J4
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:05:58 -0400
Received: from [199.232.76.173] (port=57635 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfYJ8-0004fg-CD
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:05:54 -0400
Received: from mail-ew0-f211.google.com ([209.85.219.211]:44521)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MfYJ7-0000gw-R2
	for grub-devel@gnu.org; Mon, 24 Aug 2009 08:05:54 -0400
Received: by ewy7 with SMTP id 7so2333101ewy.31
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 05:05:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=KHhmCBTaTDr/841tmTkFj0KtnDIu+cWhMQ8R/r+blOI=;
	b=H9K+CdaYOONuXgPTi3whK6bf2iggCeV3dtWGV2DQWRwL7e8s0Q3uZdKZj4CPj9W6n7
	9lllv55jrXYhK3fW+Dim6DvSgEjm66dZEip8/1toh6qtGoaJm+SufpN8fjlMwAde/ARs
	HO5idkpVdh0wBG/5u4qstZ8Rf/sG0yzwBTU+Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Cc5jTuCfyRLzChflaaylEKewqkHayVe/5Itli23BfIxuo4QB0KCvSMmGWR6uzbbjZ8
	g3yC/BEoqQDRXhheP2HWEB2crWLt5KGSpHdgEOdbhlNMQPu4c5AD4rbJrwWzcggsSCqM
	/9clNIVOSzu5hPX3pJu/Ed/b4B1WczoYsJyQQ=
MIME-Version: 1.0
Received: by 10.210.127.15 with SMTP id z15mr3971858ebc.35.1251115552776; Mon, 
	24 Aug 2009 05:05:52 -0700 (PDT)
In-Reply-To: <d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
	<20090820162856.GE10903@thorin>
	<d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>
	<20090823103905.GE4130@thorin>
	<d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
Date: Mon, 24 Aug 2009 14:05:52 +0200
Message-ID: <d7ead6de0908240505k22cc7d86r93e303bb6992b213@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Mon, 24 Aug 2009 12:05:59 -0000

> 8) COPYING contains GPLv2. fdl.texi isn't imported.
I'm not a lawyer but following is my analysis
AFAICT only example kernel is under GPL (v2 to be precise) the rest is
either custom license, unclaimed copyright or non-copyrightable.
IMO multiboot specification should be FDL with cover text "Multiboot
specification"
example kernel should be under permissive license.
configure.ac in GRUB2 could be moved to GPLv3+ instead of permissive
license (now both GRUBs have this file under all-permissive license)
(in multiboot module if we put it under GPLv3+, license will be bigger
than covered file)
autogen.sh is small
AUTHORS, ChangeLog and NEWS (whatever remains of these files) are
probably uncopyrightable
INSTALL and README will be smaller once GRUB-specific parts are
ditched. I would put them under FDL for uniformity
-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


