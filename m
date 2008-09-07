Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KcNrT-0006Xq-NK
	for mharc-grub-devel@gnu.org; Sun, 07 Sep 2008 13:15:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KcNrS-0006Wq-K1
	for grub-devel@gnu.org; Sun, 07 Sep 2008 13:15:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KcNrS-0006WJ-4T
	for grub-devel@gnu.org; Sun, 07 Sep 2008 13:15:42 -0400
Received: from [199.232.76.173] (port=49139 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KcNrR-0006W2-UQ
	for grub-devel@gnu.org; Sun, 07 Sep 2008 13:15:41 -0400
Received: from aybabtu.com ([69.60.117.155]:46065)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KcNrR-0008AY-Lu
	for grub-devel@gnu.org; Sun, 07 Sep 2008 13:15:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KcNgf-0005or-JH
	for grub-devel@gnu.org; Sun, 07 Sep 2008 19:04:35 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KcNpl-0004av-8C
	for grub-devel@gnu.org; Sun, 07 Sep 2008 19:13:57 +0200
Date: Sun, 7 Sep 2008 19:13:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080907171357.GA17596@thorin>
References: <20080803192839.GA12627@thorin> <20080803193027.GA12766@thorin>
	<1217825941.10989.26.camel@dv> <4897FA04.1060001@nic.fi>
	<1217954986.2722.4.camel@dv> <20080805200715.GA1113@thorin>
	<1217970509.2908.3.camel@dv> <20080905105403.GA26724@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080905105403.GA26724@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Move cpuid.mod to conf/i386.rmk (Re: RFC: conf/i386.rmk)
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
X-List-Received-Date: Sun, 07 Sep 2008 17:15:42 -0000

On Fri, Sep 05, 2008 at 12:54:03PM +0200, Robert Millan wrote:
> 
> Okay then.  Since it appears this kind of changes are delicate, I propose
> doing them granularly.
> 
> Here's my first patch, that moves cpuid.mod and sets the base for moving more
> stuff later (I've tested the resulting cpuid.mod is built correctly).

Committed.  I'll use this base to move similar stuff, and try to make the
i386-*.rmk files smaller this way.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


