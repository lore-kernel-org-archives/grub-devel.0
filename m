Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEwpz-0007Fp-Im
	for mharc-grub-devel@gnu.org; Thu, 29 Aug 2013 03:40:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52175)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEwps-0007EE-0e
	for grub-devel@gnu.org; Thu, 29 Aug 2013 03:40:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEwpf-0006wS-TI
	for grub-devel@gnu.org; Thu, 29 Aug 2013 03:40:07 -0400
Received: from mail-ob0-x22b.google.com ([2607:f8b0:4003:c01::22b]:52019)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VEwpf-0006w1-OE
	for grub-devel@gnu.org; Thu, 29 Aug 2013 03:39:55 -0400
Received: by mail-ob0-f171.google.com with SMTP id tb18so77761obb.16
	for <grub-devel@gnu.org>; Thu, 29 Aug 2013 00:39:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=tLDR9WTWjKb5ponfcDFHybbFldG3dRA3Qj/flUIikQ0=;
	b=f6EEkWaKsDPXz3RgKf/+U39X5hWIPTVRW+AtUpvL/WgGhO1BTP2o50Bl4wZb8LqT/J
	38JRpj9LA+nq4VeE/WH63gBc4Iw5EiiVEpDGPi/IdwjoEDt8gCs61Zhd5Y5u4ay+8aZH
	cL0ffbfNzeCmaq3/H3QVf7/EBrrmbfdzBPjdQJbxtYJ2ZaimKRpO9bVPUxIqKpjfTyyu
	ULEmj77UGf1bDmteBoMz8RGlIZM3vZeRKn0XjGiMQO9Mg6HvwXPr+TZcPqwlI8P8KpLf
	kB2cZLakeBB5z9HR0NE7P1Nsuu2bKnp4gCx3tTLiqdATxfPShwsZhJTarsuL182jNbsd
	zAtg==
X-Received: by 10.182.181.34 with SMTP id dt2mr1446214obc.30.1377761994508;
	Thu, 29 Aug 2013 00:39:54 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id qi5sm30404795obb.6.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 29 Aug 2013 00:39:53 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Thu, 29 Aug 2013 15:37:53 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB_CRYPTODISK_ENABLE undocumented
Message-ID: <20130829073753.GA29904@linux-dsax.tai.apac.novell.com>
References: <20130329164335.6d89ab0a@opensuse.site>
	<CAOx4COUHBGsbPx0nC7B1HK20TZvn6FmNp-=2FJb4Y6xOkDy86A@mail.gmail.com>
	<521E0E54.6000703@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <521E0E54.6000703@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22b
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
X-List-Received-Date: Thu, 29 Aug 2013 07:40:13 -0000

On Wed, Aug 28, 2013 at 04:51:00PM +0200, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 28.08.2013 09:05, Michael Chang wrote:
> > Hi Andrey,
> > 
> > 2013/3/29 Andrey Borzenkov <arvidjaar@gmail.com>:
> >> Is it intentional? I hit it when testing grub on encrypted partition.
> >> When no, I'll submit a patch.
> > 
> > Do you have any progress on this? Besides document it, IMHO why not we
> > consider to remove it or make it default enable to receive more
> > testing from downstream ? Is there any consequence to enable it or
> > because it's not officially supported yet?
> > 
> This option authorizes GRUB to ask user for password and wait until the
> password is supplied which can break unattended and remote boot. Think
> of theme in /usr. With the option disabled GRUB would simply skip theme
> and boot successfully. But with this option enabled it will wait for
> password until user supplies it or presses ESC.

In this case we shouldn't blame GRUB to interrupt the boot, instead
it's why the policy been made to place theme file in /usr (which's
supposed be encrypted) and expecting it to work on unattended or
remote boot.

As long as GRUB offers the option to on or off it (OK we don't remove
it as we know it's required now), it's the system setup program's
responsibity to make sure that the correct option is set for his setup
to work as intended. I do really hope that the default can be changed
for the reason that I have supplied.

Thanks,
Michael

> > Even if it's immature, more testing is welcome to get all bugs sorted
> > and resolved.
> > 
> > Thanks,
> > Michael
> > 
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> > 
> 
> 



> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Michael Chang
Software Engineer
Rm. B, 26F, No.216, Tun Hwa S. Rd., Sec.2
Taipei 106, Taiwan, R.O.C
+886223760030
mchang@suse.com
SUSE

