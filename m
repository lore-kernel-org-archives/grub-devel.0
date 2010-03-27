Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NvKO7-00030I-Fc
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2010 21:00:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NvKO5-0002z5-TJ
	for grub-devel@gnu.org; Fri, 26 Mar 2010 21:00:29 -0400
Received: from [140.186.70.92] (port=40907 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NvKO2-0002wC-9G
	for grub-devel@gnu.org; Fri, 26 Mar 2010 21:00:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <carles@pina.cat>) id 1NvKO0-0008AI-2e
	for grub-devel@gnu.org; Fri, 26 Mar 2010 21:00:26 -0400
Received: from relay1-v.mail.gandi.net ([217.70.178.75]:59189)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <carles@pina.cat>)
	id 1NvKNz-0008A4-Ti; Fri, 26 Mar 2010 21:00:24 -0400
X-Originating-IP: 217.70.178.35
Received: from mfilter1-v.gandi.net (mfilter1-v.gandi.net [217.70.178.35])
	by relay1-v.mail.gandi.net (Postfix) with ESMTP id F3165362B5;
	Sat, 27 Mar 2010 02:00:22 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at mfilter1-v.gandi.net
Received: from relay1-v.mail.gandi.net ([217.70.178.75])
	by mfilter1-v.gandi.net (mfilter1-v.gandi.net [217.70.178.35])
	(amavisd-new, port 10024)
	with ESMTP id psjg6cgFQ4YU; Sat, 27 Mar 2010 02:00:22 +0100 (CET)
X-Originating-IP: 80.32.81.197
Received: from mail.pina.cat (197.Red-80-32-81.staticIP.rima-tde.net
	[80.32.81.197]) (Authenticated sender: pina@pina.cat)
	by relay1-v.mail.gandi.net (Postfix) with ESMTPSA id 12235362AA;
	Sat, 27 Mar 2010 02:00:19 +0100 (CET)
Received: from pinux (cpc2-hari6-0-0-cust86.hari.cable.virginmedia.com
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTPA id AE66D288F2F58;
	Sat, 27 Mar 2010 02:00:18 +0100 (CET)
Received: from pinux (localhost.localdomain [127.0.0.1])
	by pinux (Postfix) with ESMTP id D5DC6723C5;
	Sat, 27 Mar 2010 01:00:17 +0000 (GMT)
Received: by pinux (Postfix, from userid 1000)
	id BA849723BF; Sat, 27 Mar 2010 00:59:17 +0000 (GMT)
Date: Sat, 27 Mar 2010 00:59:17 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100327005917.GA14712@pina.cat>
References: <20100319235656.GA1677@pina.cat> <4BACDA08.4050503@gmail.com>
	<20100327005416.GA14529@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100327005416.GA14529@pina.cat>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: jordi@gnu.org
Subject: Re: gettext util
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 27 Mar 2010 01:00:30 -0000


Hi,

On Mar/27/2010, Carles Pina i Estany wrote:

> > According to gettext manual usage messages must be internationalised on
> > per-option basis to allow reuse of e.g. --help desciption and to avoid
> > the whole big message to be marked as fuzzy if only one option changes.
> 
> I'm surprised, specially because if I get the gettext project as a
> reference:
> http://git.savannah.gnu.org/cgit/gettext.git/tree/gettext-runtime/src/gettext.c?id=c81a5234a673f6fbc0f8b7ea8f18ef73021b0a2e#n252
> 
> They are not doing. Other projects that I can remember where my LUG has
> done things (e.g. tar) is not done in this way.

not doing it has another problem: alignment.

Certainly, not doing it has the problem that you have spotted (changing
one option will mark everything has fuzzy).

Just I wanted to point to it.

-- 
Carles Pina i Estany
	http://pinux.info


