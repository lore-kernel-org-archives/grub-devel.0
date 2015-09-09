Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZZjTZ-0002xv-AC
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2015 13:48:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43708)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZZjTX-0002xh-Iq
	for grub-devel@gnu.org; Wed, 09 Sep 2015 13:48:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZZjTT-00069f-I6
	for grub-devel@gnu.org; Wed, 09 Sep 2015 13:48:03 -0400
Received: from mail.z-51.de ([78.46.183.42]:54158)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fzielcke@z-51.de>) id 1ZZjTT-000692-8h
	for grub-devel@gnu.org; Wed, 09 Sep 2015 13:47:59 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de;
	s=exim; 
	h=Content-Transfer-Encoding:Mime-Version:Content-Type:References:In-Reply-To:Date:To:From:Subject:Message-ID;
	bh=S8EyOGM5kkdPEUF2fcBDlAhxkvRdWaM4SAiOk+A7CTc=; 
	b=FzqvQZDnO6bqtlqlVJnq8D3N64hUDswC0BU5twDyGGO0cWGLHSOZDRtnmbcvEk6QkCwyFqRFqw3nrOcgs2jzl8WQd4hnseEFemu+dTGorCNLWWmny43eC93MJDBaKES/yFgoAirFRulR/yRVK24pNwYU3SHhfBE3h7k5eVQ26QY=;
Received: from tmo-103-29.customers.d1-online.com ([80.187.103.29] helo=helios)
	by mail.z-51.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
	(Exim 4.84) (envelope-from <fzielcke@z-51.de>) id 1ZZjTI-0005P7-VS
	for grub-devel@gnu.org; Wed, 09 Sep 2015 19:47:49 +0200
Message-ID: <1441820865.2932.12.camel@z-51.de>
Subject: Re: Development practices?
From: Felix Zielcke <fzielcke@z-51.de>
To: grub-devel@gnu.org
Date: Wed, 09 Sep 2015 19:47:45 +0200
In-Reply-To: <20150908175702.GA20019@l.oracle.com>
References: <20150903193429.GA19514@l.oracle.com>
	<20150908175702.GA20019@l.oracle.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.16.5-1 
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 78.46.183.42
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
X-List-Received-Date: Wed, 09 Sep 2015 17:48:04 -0000

Am Dienstag, den 08.09.2015, 13:57 -0400 schrieb Konrad Rzeszutek Wilk:
> On Thu, Sep 03, 2015 at 03:34:29PM -0400, Konrad Rzeszutek Wilk 
> wrote:

> I don't know enough about the community (or the history) to
> > understand it but would very much appreciate input.
> > And if I have offended somebody with my questions + feeble
> > analysis: my deepest apologies - and please straighten me out!
> > 
> > 
> > From what I have gathered so far the not enough reviewers
> > is tied in folks being overworked - so there simply was no
> > point of posting on the mailing list as nobody had the time
> > to review it or test it properly?
> > 

Hi Konrad,

back in 2008/2009 (when Marco Gerards gave over Maintainance to Robert
Millan) there were indeed not much people actively reviewing code.

Active people on the mailing list was just given commit access. It was
expected that they only commit stuff without posting which doesn't need
a review and complies with the rules back at that time.

Due to me missing a few years on the mailing list, I can't tell you
unfortunately how it compares to today.



