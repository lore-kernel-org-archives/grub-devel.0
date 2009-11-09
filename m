Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7cO8-0003GY-Mx
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 17:07:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7cO7-0003G9-Er
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:07:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7cO2-0003Dr-ED
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:07:03 -0500
Received: from [199.232.76.173] (port=56954 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7cO2-0003Dl-99
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:06:58 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:34053 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N7cO1-000162-Lx
	for grub-devel@gnu.org; Mon, 09 Nov 2009 17:06:57 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7cNy-0001mD-O5
	for grub-devel@gnu.org; Mon, 09 Nov 2009 23:06:54 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N7cNy-0005n3-7o
	for grub-devel@gnu.org; Mon, 09 Nov 2009 23:06:54 +0100
Date: Mon, 9 Nov 2009 23:06:54 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091109220654.GA22226@thorin>
References: <4AF85568.7080105@duboucher.eu> <20091109181010.GA7372@thorin>
	<4AF85C54.3080302@gmail.com> <20091109182518.GA14767@thorin>
	<ca0f59980911091036n36a74f10r12fbe67434eeaf8d@mail.gmail.com>
	<4AF86387.7090307@gmail.com>
	<ca0f59980911091049u2114ac5ft5bcf17178a3d2b77@mail.gmail.com>
	<4AF885EE.7000709@duboucher.eu> <4AF88AEF.8010102@gmail.com>
	<4AF88D14.2030108@duboucher.eu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AF88D14.2030108@duboucher.eu>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Imminent bugfix release (1.97.1)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2009 22:07:03 -0000

On Mon, Nov 09, 2009 at 10:43:48PM +0100, Duboucher Thomas wrote:
> 	Well, the only way to solve that problem would be IMHO to add a limit
> to the size of s2, and use this maximum size as an end condition for the
> 'for' statement. Any better idea? :)

We have a maximum line read size anyway.  If we do this, we might as
well make that limit global so that the macro can be shared with
this routine.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


