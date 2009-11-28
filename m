Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NESdc-0005hk-21
	for mharc-grub-devel@gnu.org; Sat, 28 Nov 2009 14:07:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NESdb-0005h2-5e
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:07:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NESdW-0005cE-2J
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:07:18 -0500
Received: from [199.232.76.173] (port=45475 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NESdV-0005c1-QC
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:07:13 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41742 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NESdV-0008FI-D4
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:07:13 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NESdS-00019V-CD
	for grub-devel@gnu.org; Sat, 28 Nov 2009 20:07:12 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NESdR-0006ha-Rv
	for grub-devel@gnu.org; Sat, 28 Nov 2009 20:07:09 +0100
Date: Sat, 28 Nov 2009 20:07:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091128190709.GC25683@thorin>
References: <20091128111409.GA17183@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091128111409.GA17183@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: new function: grub_printfnl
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
X-List-Received-Date: Sat, 28 Nov 2009 19:07:19 -0000

On Sat, Nov 28, 2009 at 11:14:09AM +0000, Carles Pina i Estany wrote:
> 
> Hello,
> 
> Gettextizzing files I have a very common situation:
> grub_printf ("Bla bla bla\n");
> 
> That I have to change to:
> grub_printf (_("Bla bla bla"));
> grub_putchar ('\n');

Uhm I wonder what's the common approach to this.  Maybe Jordi or someone
else can tell?

> Other question: doing this "trivial" change and adding some more _("")
> in file means that I have to change the copyright date?

There's no clear theshold.  But in this particular case I wouldn't.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


