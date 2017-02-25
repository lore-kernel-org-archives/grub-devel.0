Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1chbKc-0006Xk-7W
	for mharc-grub-devel@gnu.org; Sat, 25 Feb 2017 07:20:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56303)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <andy@strugglers.net>) id 1chbKW-0006UJ-My
	for grub-devel@gnu.org; Sat, 25 Feb 2017 07:20:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <andy@strugglers.net>) id 1chbKV-0004PS-Qa
	for grub-devel@gnu.org; Sat, 25 Feb 2017 07:20:04 -0500
Received: from mail.bitfolk.com ([2001:ba8:1f1:f019::25]:60090)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <andy@strugglers.net>) id 1chbKV-0004Ox-EA
	for grub-devel@gnu.org; Sat, 25 Feb 2017 07:20:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitfolk.com;
	s=alpha; 
	h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=cwTyQbWbO0iHyY5qMsvVmA36fTHBUOvg7f3ev2Us5DY=; 
	b=6DqUMqNnuY0wT3GDzCfX1kI2vNGuBiGi2aw+NqRKIjpqbWYXDa3NE6c39nJz5rObw7loRm6pxIinyYAnouDqBWhdxbjfUTPi7zQi7IEshKibPeiveRpHBfmTh/i6uj3wtUVWaWc77BXK66UdyTHdLx5JS1KRRPnuWed6g09Y50IeD+4rkROQm+XUQX4Vzzq2qC12UV6ZlyDnBU2RU/tYnuYyadpW7AtMX5P9iv8d698EbiDcimjYSoSqIsHTfPN+o+CghvIECkF+Dmo8F6gyereAKnNCrlWvlQnHLx+2wIVuMEWsDg8ZjsETZhgDbbkxKBRWdlm/pxcnrBIj4IzISw==;
Received: from andy by mail.bitfolk.com with local (Exim 4.72)
	(envelope-from <andy@strugglers.net>)
	id 1chbKO-0000n7-F7; Sat, 25 Feb 2017 12:19:56 +0000
Date: Sat, 25 Feb 2017 12:19:56 +0000
From: Andy Smith <andy@strugglers.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: arvidjaar@gmail.com
Subject: Re: pvgrub2 legacy_configfile issues: /sbin/init exec error -8
Message-ID: <20170225121956.GG1804@bitfolk.com>
References: <20170211135314.GY21587@bitfolk.com>
	<ea0a82ac-4879-df9c-8f00-64901dd4dbd6@gmail.com>
	<20170211152643.GH1804@bitfolk.com>
	<20170211171934.GJ1804@bitfolk.com>
	<c2aac08e-3249-c97f-ea41-be13c8c63991@gmail.com>
	<CAEaD8JPFfFvRk8Vk9vYCqWd_aRYFS_BxwvVVbFi4oWGYGOYB1A@mail.gmail.com>
	<b4fbe398-a79c-49f7-4da4-bdb9a32821c5@gmail.com>
	<CAEaD8JOztgb3gHu5Y=LHieaSiPwKe45Mbjy6b29oNFq-rqTy1g@mail.gmail.com>
	<CAEaD8JPLRvVroeDbt3skkF+Z1mMF+MpWi6=f+86srNaz4QJ5Xw@mail.gmail.com>
	<847c5cb3-e850-fa3b-a483-fb8b625d7816@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <847c5cb3-e850-fa3b-a483-fb8b625d7816@gmail.com>
OpenPGP: id=BF15490B; url=http://strugglers.net/~andy/pubkey.asc
X-URL: http://strugglers.net/wiki/User:Andy
User-Agent: Mutt/1.5.20 (2009-06-14)
X-SA-Exim-Connect-IP: <locally generated>
X-SA-Exim-Mail-From: andy@strugglers.net
X-SA-Exim-Scanned: No (on mail.bitfolk.com); SAEximRunCond expanded to false
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 2001:ba8:1f1:f019::25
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
X-List-Received-Date: Sat, 25 Feb 2017 12:20:09 -0000

Hi Andrei, Vladimir,

On Sat, Feb 25, 2017 at 08:27:55AM +0300, Andrei Borzenkov wrote:
> 25.02.2017 02:22, Vladimir 'phcoder' Serbinenko пишет:
> > diff --git a/grub-core/commands/legacycfg.c b/grub-core/commands/legacycfg.c
> > index dd9d9f1..b32f3c7 100644
> > --- a/grub-core/commands/legacycfg.c
> > +++ b/grub-core/commands/legacycfg.c
> > @@ -517,7 +517,7 @@ grub_cmd_legacy_initrd (struct grub_command *mycmd
> > __attribute__ ((unused)),
> > #endif
> > );
> > 
> > - return cmd->func (cmd, argc, args);
> > + return cmd->func (cmd, argc ? 1 : 0, args);
> > }
> > if (kernel_type == MULTIBOOT)
> > {
> > 
> 
> Looks OK as stop gap. @Andy, could you test it?	

Yep, this works also.

Cheers,
Andy

