Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Me5ks-0004d5-CL
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 07:24:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Me5kq-0004ah-C4
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:24:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Me5kl-0004Wj-GX
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:24:27 -0400
Received: from [199.232.76.173] (port=34485 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Me5kk-0004WN-Iv
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:24:22 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:61798)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Me5kk-00019Q-Fi
	for grub-devel@gnu.org; Thu, 20 Aug 2009 07:24:22 -0400
Received: by bwz22 with SMTP id 22so4653702bwz.42
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 04:24:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uRqlou9aV/++y+GsbngGI70AZM0dIZVDQZ71Tcjuct8=;
	b=cmHyhvSPLgDYWRbL92mW3B4ZIcilKdmyWZK+5bf3Zl7hYiQJ4fiCvEzN3EPwje9DDM
	1SXVE/8E1KB08dYpegUUY9cK6SYIWR4ThZ94kkLA3hIXvooKhb7mu6XySrU/h6XAXEM8
	B4UEAC/eHheh/4efkINCCnlTHyCbPeJme/tOw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=prcnNuq75PkuWG2Jnf1NOD7KwSPnV2CmzrFxN8+ONG3Cv5LCogeNvJ5fSlRKGMMwGS
	Ee10KnktX0tYSYQ6JBJg+QAD2F6JlS55D1+CUIGPo/SwrQNyzo7B/i3ZRcKTFUCcP9qp
	A+QnPPXIHzB8q42JDpwiN/UzuNq/OwFEwykK4=
MIME-Version: 1.0
Received: by 10.204.154.209 with SMTP id p17mr5962472bkw.104.1250767460894; 
	Thu, 20 Aug 2009 04:24:20 -0700 (PDT)
In-Reply-To: <200908201315.13428.michael@gorven.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<200908201315.13428.michael@gorven.za.net>
Date: Thu, 20 Aug 2009 13:24:20 +0200
Message-ID: <d7ead6de0908200424t1014cw94f9b989c1648dd3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Thu, 20 Aug 2009 11:24:28 -0000

On Thu, Aug 20, 2009 at 1:15 PM, Michael Gorven<michael@gorven.za.net> wrote:
> On Thursday 20 August 2009 12:58:50 Michal Suchanek wrote:
>> How does TPM protest your machine from physical access? I thought it's
>> a small chip somewhere on the board, not a steel case around the
>> machine.
>
> The TPM can be configured to only divulge the secret once it's been proven
> that only the intended software is running.
>
Proven? As any chip it can only know what's on its pins. High-tech
electric lab equipment can fool any chip. Asking nicely at university
most students can gain access to one.
> --
> http://michael.gorven.za.net
> PGP Key ID 1E016BE8
> S/MIME Key ID AAF09E0E
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


