Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4vR9-0006JL-VX
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2011 09:27:52 -0400
Received: from [140.186.70.92] (port=43847 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4vR7-0006Ic-76
	for grub-devel@gnu.org; Wed, 30 Mar 2011 09:27:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q4vR2-0007kM-1u
	for grub-devel@gnu.org; Wed, 30 Mar 2011 09:27:49 -0400
Received: from web63505.mail.re1.yahoo.com ([69.147.97.60]:36918)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q4vR1-0007kB-TZ
	for grub-devel@gnu.org; Wed, 30 Mar 2011 09:27:44 -0400
Received: (qmail 19702 invoked by uid 60001); 30 Mar 2011 13:27:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1301491663; bh=g1SRjiOdjcRtKioofWX2fd0cdqyGzP/g2hvsDCjW5Wo=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=Wmw9pWpAI270Eytr3UkomnzsafCMjqO+Z6YzKdY72Q/O12XgaGyaMlYt4QyOMusRCJGO42y4BF425E6xAxCHVQnPUhur9ghXRXpOgdtAeD5z1RpaK4KTow3xrXzkitXrvNfSbNH8Jrl4AysVqyTHA7kgYqyXijYqjhMvKNoZ23Q=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=TZLJdjMXCUPz8BwLZltHkaPQ2ai6XcMsZVOsmObvHYJs24GnvLEnhb4iYhwkk9vv5gAJDLpsJHVni2/kY4w0OlFO3gbB5L2NNhGLM++G1zimF30+XwK9B7YDOIYju2d056bqWvvAbUQ1yJDC11MtKgas1zs4JDo+rzQiMAmzSIY=;
Message-ID: <242020.13556.qm@web63505.mail.re1.yahoo.com>
X-YMail-OSG: q.vhyXYVM1nGDUC4n67c6eFti5MSHJcN9O3z7TW7G25Xs4S
	nCmNJFd6rIqBauoa7acry1ipgO17sHiy.2sDKE3zaBX40HT26NC9ZOONT5Nj
	vApKYBh_yIaY.CJep6EDL_NY.AAqrSGtKQF8ng2aW9SEdVc5ZOqbqgQ1LDLA
	A7rUbpH3zP4iuDdKmqYyq8.1c1IYCJRx1If0BID3SKCbvoUu855_JMjMjWf6
	rKkfUN1560eJLF8dvhc.kbQVcOfoJ71hCo0b.myX9M6Ee4JDEj_yHgPztRhk
	IorVg6JDjaoijfCChGxUcx_df2MZzYJ.uM7ypfSH07vnvugL.lliSX5PHotC
	bOn2nzHdwNw--
Received: from [189.163.80.134] by web63505.mail.re1.yahoo.com via HTTP;
	Wed, 30 Mar 2011 06:27:43 PDT
X-Mailer: YahooMailClassic/12.0.2 YahooMailWebService/0.8.109.295617
Date: Wed, 30 Mar 2011 06:27:43 -0700 (PDT)
From: Gus Zernial <gus_zernial@yahoo.com>
To: grub-devel@gnu.org
In-Reply-To: <AANLkTinjY+y-xtZYT5y_6JMg_bQWmYo+rom0nHKfB_a6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
X-Received-From: 69.147.97.60
Subject: Re: Out of Memory Error
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Mar 2011 13:27:50 -0000

I can believe it's a BIOS problem, but ... 120 GB is a "large drive"?


--- On Tue, 3/29/11, Jordan Uggla <jordan.uggla@gmail.com> wrote:

> From: Jordan Uggla <jordan.uggla@gmail.com>
> Subject: Re: Out of Memory Error
> To: "The development of GNU GRUB" <grub-devel@gnu.org>
> Cc: "Gus Zernial" <gus_zernial@yahoo.com>
> Date: Tuesday, March 29, 2011, 6:00 PM
> 2011/3/29 Gus Zernial <gus_zernial@yahoo.com>:
> > Thanks for your reply. First of all, the error is "Out
> of disk", not
> > "Out of memory", my bad
> 
> "Out of disk" is a very different error from "Out of
> memory". "Out of
> disk" means that you have a buggy BIOS which can't handle
> large drives
> properly. To work around this create a small /boot/
> partition near the
> beginning of the drive.
> 
> -- 
> Jordan Uggla (Jordan_U on irc.freenode.net)
> 

