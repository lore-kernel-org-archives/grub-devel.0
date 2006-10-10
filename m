Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXPhG-000640-1w
	for mharc-grub-devel@gnu.org; Tue, 10 Oct 2006 18:03:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXPhD-00062N-E4
	for grub-devel@gnu.org; Tue, 10 Oct 2006 18:03:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXPhB-000614-EQ
	for grub-devel@gnu.org; Tue, 10 Oct 2006 18:03:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXPhB-00060u-CW
	for grub-devel@gnu.org; Tue, 10 Oct 2006 18:03:29 -0400
Received: from [69.90.100.5] (helo=titanium.v3.ca)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GXPp2-0005f8-Ew
	for grub-devel@gnu.org; Tue, 10 Oct 2006 18:11:36 -0400
Received: from titanium.v3.ca (localhost [127.0.0.1])
	by titanium.v3.ca (8.13.2/8.13.2/Debian-1) with ESMTP id k9AM3NFt000317
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Tue, 10 Oct 2006 15:03:23 -0700
Received: (from jbailey@localhost)
	by titanium.v3.ca (8.13.2/8.13.2/Submit) id k9AM3NHo000316
	for grub-devel@gnu.org; Tue, 10 Oct 2006 15:03:23 -0700
X-Authentication-Warning: titanium.v3.ca: jbailey set sender to
	jbailey@raspberryginger.com using -f
Date: Tue, 10 Oct 2006 15:03:23 -0700
From: Jeff Bailey <jbailey@raspberryginger.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061010220323.GC29394@titanium.v3.ca>
References: <1159443706.451bb4fad4e1a@imp6-g19.free.fr>
	<87hcys9k6r.fsf@night.trouble.net>
	<87r6xg6nr5.fsf@night.trouble.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r6xg6nr5.fsf@night.trouble.net>
User-Agent: Mutt/1.5.6+20040907i
Subject: Re: Grub for ia64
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
X-List-Received-Date: Tue, 10 Oct 2006 22:03:32 -0000

On Tue, Oct 10, 2006 at 08:15:26PM +0200, Johan Rydberg wrote:
> Johan Rydberg <jrydberg@night.trouble.net> writes:
> 
> > Anyhow, when I get a few more minutes over I'll try to review your
> > patches more in depth.  
> 
> A few comments;
> 
>  * Would it be possible for you to rewrite kern/ia64/efi/startup.S,
>    so that you hold the copyright for it?
> 
>  * Same goes for kern/ia64/efi/reloc_ia64.S.

Who holds the copyright now?  If it's folks at HP, we can probably get a
disclaimer for it.

Tks,
Jeff Bailey

-- 
I do not agree with a word you say, but I will defend to the death your
right to say it. 
 - Voltaire


