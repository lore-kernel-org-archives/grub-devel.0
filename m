Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPHn5-0000Kb-Dk
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 14:59:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38804)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TPHn3-0000Ju-Cs
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:59:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TPHn2-0004QW-Eq
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:59:25 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:52304)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TPHn2-0004QI-AP
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:59:24 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 8FBA220803
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 14:59:22 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Fri, 19 Oct 2012 14:59:22 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Fri, 19 Oct 2012 14:59:22 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB for ARM based devices
Message-ID: <20121019185922.GH18610@csclub.uwaterloo.ca>
References: <CAH+uV=y8NFiJKgb15JQw3OWQPWGYOavzpRGA3kTb9ftonCWutA@mail.gmail.com>
	<20121019184034.GG18610@csclub.uwaterloo.ca>
	<CAH+uV=y7ivQfBxnhPhLXy_7_oZoAd7=Tk-_bZim7FVp-zK24_w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAH+uV=y7ivQfBxnhPhLXy_7_oZoAd7=Tk-_bZim7FVp-zK24_w@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Fri, 19 Oct 2012 18:59:26 -0000

On Fri, Oct 19, 2012 at 07:43:17PM +0100, Adam Hunston wrote:
> Actually I had not thought of that, and I believe the firmware is expected
> to be loaded by something like uboot...

Well uboot is firmware (and a boot loader).

But maybe uboot could load grub, although what is the point in that?
(I can think of a few, but maybe you have better ones.)

-- 
Len Sorensen

