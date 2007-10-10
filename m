Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IfjDG-0001mX-6l
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2007 17:35:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IfjDE-0001mC-PK
	for grub-devel@gnu.org; Wed, 10 Oct 2007 17:35:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IfjDB-0001jZ-7W
	for grub-devel@gnu.org; Wed, 10 Oct 2007 17:35:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IfjDB-0001jS-49
	for grub-devel@gnu.org; Wed, 10 Oct 2007 17:35:25 -0400
Received: from rv-out-0910.google.com ([209.85.198.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IfjDA-0003IU-O7
	for grub-devel@gnu.org; Wed, 10 Oct 2007 17:35:24 -0400
Received: by rv-out-0910.google.com with SMTP id c27so276045rvf
	for <grub-devel@gnu.org>; Wed, 10 Oct 2007 14:35:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=XX2WUTpdGDYN5CgntxKYrb3X0MoaxZq5YXLiW6u72JE=;
	b=UxN+UH2iJb0NVzTYNX1dXMo8axl1wfMBh6QK5mw5e6jzrb20HxK257Tx2KazpFewh5RuewJAMY+CI44Bt1RShKNveV5QlRC3zwFfQJRBlW/rHjDbkhpgETebiHuvBwd7e2EFN0nNfVScmXFtLW7307iC8IEsD3F4yv5QHrnjs4c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=udp5xHMnIAay7Q70nwXSNw0YpPkciMW2gcshPaCMdyx9J377Ekkaz9BN+CNV6l2tY5rB55IEFvrk28GCQrWQGD4KJ4gtX30I16dwPybFotqLn4F5PpF/W851e4GjLYjgAUfBQnCBZwm+hmiVu/8oyeEcPfxpNYVIHRWsLxJeklw=
Received: by 10.114.156.1 with SMTP id d1mr1281589wae.1192052120582;
	Wed, 10 Oct 2007 14:35:20 -0700 (PDT)
Received: by 10.114.26.2 with HTTP; Wed, 10 Oct 2007 14:35:20 -0700 (PDT)
Message-ID: <8a2a06bb0710101435vc0da37o3600611bf223906c@mail.gmail.com>
Date: Wed, 10 Oct 2007 23:35:20 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071010192711.GB26777@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
	<20071010192711.GB26777@thorin>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Workaround for grub_ofdisk_read()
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
X-List-Received-Date: Wed, 10 Oct 2007 21:35:29 -0000

Hell[o]


> woops. actual is never != actual!! what is this supposed to do?  If it works
> like grub_ieee1275_seek, I suppose what we want is to zero it and then compare
> it with 0? (instead of with itself ;-)).

I must be completly blind to not notice this ;(

-- 
--- Marcin 'Morgoth' Kurek ---


