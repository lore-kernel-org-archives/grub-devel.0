Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5XNU-0008I4-HZ
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 04:12:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W5XNO-0008Hv-4e
	for grub-devel@gnu.org; Tue, 21 Jan 2014 04:12:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W5XNH-0008Qy-FF
	for grub-devel@gnu.org; Tue, 21 Jan 2014 04:12:06 -0500
Received: from mail-ob0-x231.google.com ([2607:f8b0:4003:c01::231]:51366)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1W5XNH-0008Qn-AL
	for grub-devel@gnu.org; Tue, 21 Jan 2014 04:11:59 -0500
Received: by mail-ob0-f177.google.com with SMTP id wp18so6399454obc.36
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 01:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:subject:message-id:references:mime-version
	:content-type:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=78schocHvZJghAHE/+Odu7WzMK06vCtlY0o4J6UPi4E=;
	b=Ouk37B8Drchd8XOE7qwRaGzYhf0elICUbPsWK4plqv/g8lFnG5r/5f4K/xjcOoSXe5
	951FZ3/zVaKwmAmA/nmdMLOVxyMBOMi1BSJzhT93RHFOecQdpEXijyy65+7h6oORMrNZ
	A9feHAwbxCowmVOAZW3xOu0Ju0jgE/GEQ/hNJfZgsr36WFIOr3dad8EbUmPyRYFu4An0
	bsbmUwolh8ilBb18Fk9bgPTYow97J+6Gv6fAUgbgZOMaZMAGgtorqgT9wJ66vUlc4gWV
	G5zmXbNj7hc7TahEzqLD/Ftxm/SJg4b/5o9bo7X4IgEfjEexX+dlazXiKUY8spRWB4r1
	vkpA==
X-Received: by 10.182.243.161 with SMTP id wz1mr19752925obc.10.1390295518538; 
	Tue, 21 Jan 2014 01:11:58 -0800 (PST)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id qe2sm6505503obc.1.2014.01.21.01.11.55
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 01:11:57 -0800 (PST)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Tue, 21 Jan 2014 17:08:58 +0800
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: booting btrfs
Message-ID: <20140121090858.GA22703@linux-dsax.tai.apac.novell.com>
References: <CAOx4COVPq906xv0WyG1+XFXv+nUP-KnR+TZ2_Eu19O4gV94MMA@mail.gmail.com>
	<52B4364F.9020900@gmail.com>
	<CAOx4COXRr1pSO0N9q7kxYRv1WToOxy09Q4z12Km8wKK3Oh-Dbg@mail.gmail.com>
	<946948C6-BC06-4E4E-A22A-DF6EF86802DE@colorremedies.com>
	<CAOx4COVrGuoy2eNWqzMDUMPcjehD2NwUp3p_nhnaHDfECG5cYg@mail.gmail.com>
	<2FA74EFF-1716-4BDA-A8CA-4C63B0682325@colorremedies.com>
	<52B90B83.3090104@gmail.com>
	<20140110222338.02c17964@opensuse.site>
	<CAOx4COV7H6aWy4ugad3jEr4fJ+7T95TjT+Unw609+DvtFPA_XQ@mail.gmail.com>
	<52DE2B3E.3060707@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52DE2B3E.3060707@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::231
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
X-List-Received-Date: Tue, 21 Jan 2014 09:12:11 -0000

On Tue, Jan 21, 2014 at 09:09:34AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 13.01.2014 06:05, Michael Chang wrote:
> >   --split --run=10_linux,20_linux_xen
> You shouldn't assume that only files you installed are the ones
> available. E.g. memtest adds its own config to /etc/grub.d. To disable
> os-prober use GRUB_DISABLE_OS_PROBER
> 

My idea is that some scripts under /etc/grub.d/ could be rather
isolated with others and would benefit from this feature that could
update it's own changes transparent to others. OTOH bulk update seems
to be more safe and consistent, but sometimes it's cumbersome.

Thanks,
Michael
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


