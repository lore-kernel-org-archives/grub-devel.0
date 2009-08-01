Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXGL6-0001dI-8I
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 11:17:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXGL4-0001Zr-9C
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:17:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXGKz-0001UU-Ks
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:17:37 -0400
Received: from [199.232.76.173] (port=40432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXGKz-0001UR-FO
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:17:33 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:58362)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MXGKz-0000UG-49
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:17:33 -0400
Received: by bwz22 with SMTP id 22so2179775bwz.42
	for <grub-devel@gnu.org>; Sat, 01 Aug 2009 08:17:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9wOGJW3Vbobh93WMDpftt0Wm53e0giK2/a9jKufw66M=;
	b=Gt2pXiyos89EV99rjmwpY+7ncUI0I2nOqTCSJrzFCZzEXb9KLFHV09JG61BWdt3nDU
	s3e3GmoLjv0tiwJFQKprNXWtUED6RvbqHIF7lGKbKITxvG1oZOmjWnaRyxyaGKcH2MyV
	X5BoupX25a3NZ/MIHhCKWLNvy3GMQPTGWb3kE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=sWMkEFxIbINQgyHUgMgQnXj8Vkp0OvToFJ8XBi7WnRpn02VT19DrbAzEQkDqFezRjZ
	+uC/+NJUG8N1rcDAsRj33Q1TyQ/Xoc8N6FWH1B3NPCgUzvo8nEQJ9ATm8KFO8/MxHAyl
	X7bKB+uJROCvSPelv9XOHZMyomMOjNcCf0Lrs=
MIME-Version: 1.0
Received: by 10.204.67.80 with SMTP id q16mr4132316bki.116.1249139852251; Sat, 
	01 Aug 2009 08:17:32 -0700 (PDT)
In-Reply-To: <a5d587fb0908010814m2258e7degfa41c2d24d4b07d0@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230250h13df5d6du29ce32ef0e187123@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<a5d587fb0908010814m2258e7degfa41c2d24d4b07d0@mail.gmail.com>
Date: Sat, 1 Aug 2009 17:17:32 +0200
Message-ID: <d7ead6de0908010817g2a3a356bk7826fa92ad1b7daf@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Sat, 01 Aug 2009 15:17:38 -0000

On Sat, Aug 1, 2009 at 5:14 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
> 2009/8/1 Robert Millan <rmh@aybabtu.com>:
> I guess the current initialization is somewhat fishy. I haven't looked
> at the code so far but the way it works is odd. When I change output
> to gfxterm it apparently tries to initialize the vbe graphics but it
> fails to find any videomode unless I run vbetest before starting
> gfxterm.
>
> The situation is the same both pre- and post- split.

insmod vbe

Autoload right driver would be nice. Perhaps having a list of pairs
(PCI vendor; driver) ?
>
> Thanks
>
> Michal
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


