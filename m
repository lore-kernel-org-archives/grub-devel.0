Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me5yv-0001D1-BO
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 07:39:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me5yp-0001BT-Qn
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:38:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me5yj-00017P-IE
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:38:54 -0400
Received: from [199.232.76.173] (port=50884 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me5yg-00017I-Uf
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:38:48 -0400
Received: from mail-fx0-f226.google.com ([209.85.220.226]:63367)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Me5yg-0003Wh-FX
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:38:46 -0400
Received: by fxm26 with SMTP id 26so4147102fxm.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 04:38:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=UOKXZc4mgk/QL1is6qMfO03Q6m6iWYx8JdRwboy7t+8=;
	b=COpTgvN0Fvim+PJswYGXMkJT43TsmTLzFHWz0OMbxwVbzJAlarVTv9aiAIsN01b4PT
	2Vpg12vUcx85llDNreZK0tkeJpa5O79FIt8Fb3dYvV9AD7FnN6rWl6GFRvAzj3RPKDib
	7uagLNYh/58WH/MdB2hm62VrxbiOEtyjr1fHs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=oJIYl2/iYVpcJPqfsAWCsryNKT8v+D3bbubowH9MtTeo+03bWcP0Ow6H+SUBr8fLUp
	gDICmBKk/emusCwR6GxPsub4piwmdX65h6yr/whTTajc0qUoflL1y1DYZovBmWzXz3so
	lVfYxmN/sptj7ysVVAS8fLzi3294nHk18SkFs=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.214.12 with SMTP id m12mr4996153fgg.55.1250768325192; Thu, 
	20 Aug 2009 04:38:45 -0700 (PDT)
In-Reply-To: <d7ead6de0908200424t1014cw94f9b989c1648dd3@mail.gmail.com>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<200908201315.13428.michael@gorven.za.net>
	<d7ead6de0908200424t1014cw94f9b989c1648dd3@mail.gmail.com>
Date: Thu, 20 Aug 2009 13:38:45 +0200
X-Google-Sender-Auth: f1f2771e487d3cab
Message-ID: <a5d587fb0908200438u17d04028qf2c833de11005227@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Thu, 20 Aug 2009 11:38:56 -0000

2009/8/20 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Thu, Aug 20, 2009 at 1:15 PM, Michael Gorven<michael@gorven.za.net> wrote:
>> On Thursday 20 August 2009 12:58:50 Michal Suchanek wrote:
>>> How does TPM protest your machine from physical access? I thought it's
>>> a small chip somewhere on the board, not a steel case around the
>>> machine.
>>
>> The TPM can be configured to only divulge the secret once it's been proven
>> that only the intended software is running.
>>
> Proven? As any chip it can only know what's on its pins. High-tech
> electric lab equipment can fool any chip. Asking nicely at university
> most students can gain access to one.

I doubt this is even necessary. What's the real difference between
mounting the chip on the mainboard and plugging one into an external
port (besides the inability to use content encrypted by the chip on
different machine if you wanted to)?

Thanks

Michal


