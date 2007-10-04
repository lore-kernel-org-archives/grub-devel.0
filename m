Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IdXog-0006nK-3D
	for mharc-grub-devel@gnu.org; Thu, 04 Oct 2007 17:01:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IdXoe-0006mt-P1
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:01:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IdXod-0006mC-2m
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:01:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IdXoc-0006m8-Oy
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:01:02 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IdXoc-0000yj-9i
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:01:02 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IdXoa-00049t-9u; Thu, 04 Oct 2007 23:01:01 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IdXoE-0006Jc-HW; Thu, 04 Oct 2007 23:00:38 +0200
Date: Thu, 4 Oct 2007 23:00:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071004210038.GD23726@thorin>
References: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Cc: myfreneticvisions-grub@yahoo.it
Subject: Re: how does trusted grub work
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
X-List-Received-Date: Thu, 04 Oct 2007 21:01:04 -0000

On Thu, Oct 04, 2007 at 03:11:53PM +0200, myfreneticvisions-grub@yahoo.it wrote:
> hello everyone
> 
> i don't know if this is the better place to post my question...whatever..i try...
> 
> i'm studying the TPM chip in the Trusted/Secure  boot for my stage!
> i red some pages from
> 
> https://prosec.trust.rub.de/trusted_grub_details.html#howdoesitwork
> 
>  about implementation of trusted grub and i think that that is what i'm looking for!

Hi!

"Trusted Computing" is a propaganda term, designed to make you believe you
can trust your computer when in fact so-called Trusted Computing is designed
to make your computer obbey someone else.  For this reason, it would be more
accurate to refer to it as Treacherous Computing, and hence Treacherous
GRUB.

A Treacherous version of GRUB would be one that refuses to obbey the user, or
tells another component of the system that the user is not trusted so that it
can refuse to obbey her.  I'm afraid we have none of that.

For more details on what Treacherous Computing really is, see:

  http://www.gnu.org/philosophy/can-you-trust.html

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


