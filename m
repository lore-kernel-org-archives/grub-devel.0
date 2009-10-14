Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1My6zh-00087Y-Ly
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2009 12:46:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1My6zg-000866-9n
	for grub-devel@gnu.org; Wed, 14 Oct 2009 12:46:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1My6zb-00081J-Ck
	for grub-devel@gnu.org; Wed, 14 Oct 2009 12:46:31 -0400
Received: from [199.232.76.173] (port=49847 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1My6zb-000817-7X
	for grub-devel@gnu.org; Wed, 14 Oct 2009 12:46:27 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36993 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1My6za-0000Z7-NF
	for grub-devel@gnu.org; Wed, 14 Oct 2009 12:46:26 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1My6zZ-0001XK-4E
	for grub-devel@gnu.org; Wed, 14 Oct 2009 18:46:25 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1My6zY-0000Tp-Fj
	for grub-devel@gnu.org; Wed, 14 Oct 2009 18:46:24 +0200
Date: Wed, 14 Oct 2009 18:46:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091014164624.GB1739@thorin>
References: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
	<1254926336.2818.5.camel@fz.local>
	<b2ac5deb0910120521w5ea01b0eje50500ee46ec878b@mail.gmail.com>
	<b1ebdcad0910121636j5fa9a946o24950fe0148f8d1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b1ebdcad0910121636j5fa9a946o24950fe0148f8d1@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Handling multiple cores by GRUB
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
X-List-Received-Date: Wed, 14 Oct 2009 16:46:32 -0000

On Tue, Oct 13, 2009 at 10:06:59AM +1030, Brendan Trotter wrote:
> Hi,
> 
> On Mon, Oct 12, 2009 at 10:51 PM, Swapnil Pimpale
> <swapnil.pict@gmail.com> wrote:
> > Actually we are doing an academic project in which we need to have two cores
> > of Intel Core 2 Duo, running inside the GRUB simultaneously. For that we
> > need to send an IPI from primary core to the secondary core.  Can you
> > suggest any pointers to implement this? Has someone done anything similar to
> > this before?
> 
> Is there any sane reason for this? None of GRUB's code is designed for
> multiple CPUs, and I'd assume that no firmware is designed to handle
> multiple CPUs either (I know that "PC BIOS" isn't), and I expect that
> if you wasted your time and got multiple CPUs running inside GRUB then
> one of the CPUs would do everything while any extra CPU/s would do
> nothing (until an OS is started and you need to shut down the "do
> nothing" CPU/s).

I don't buy the idea of GRUB having multi-thread;  we're a bootloader,
not the kernel of an OS.  However, support for multiple CPUs could be
useful if we treat secondary CPUs as a co-processor (i.e. without
preemption) and sync with it the same way we do with other hardware,
e.g.:

  int end = 0;
  void foo () { do_stuff1 ();  end = 1; }
  do_stuff_in_cpu2 (foo);
  do_stuff2 ();
  while (! end);

But I don't think this would be desireable except in very specific situations,
and I'm not sure which ones.  Perhaps loading a compressed file would be an
example (so that uncompression and disk poll can be done in parallel).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


