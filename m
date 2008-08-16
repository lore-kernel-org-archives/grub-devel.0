Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUKqb-00060H-HH
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 08:25:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUKqZ-0005yR-9c
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:25:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUKqY-0005xf-Lq
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:25:30 -0400
Received: from [199.232.76.173] (port=58453 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUKqY-0005xW-Gt
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:25:30 -0400
Received: from aybabtu.com ([69.60.117.155]:39925)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUKqW-0002lg-Sd
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:25:29 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUKi7-0008Lj-QW
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:16:48 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUKpI-0001lm-SP
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:24:12 +0200
Date: Sat, 16 Aug 2008 14:24:12 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080816122412.GC6334@thorin>
References: <1218732044.8610.2.camel@fz.local>
	<1218810370.4406.20.camel@fz.local> <87myjemj4k.fsf@xs4all.nl>
	<1218812167.4705.11.camel@fz.local>
	<ca0f59980808150800x52a852bdh56a5b2216cd6f7c3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808150800x52a852bdh56a5b2216cd6f7c3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [Fwd: Re: Bug#495049: grub-pc: does not boot because module
	"normal" is not loaded]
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
X-List-Received-Date: Sat, 16 Aug 2008 12:25:31 -0000

On Fri, Aug 15, 2008 at 11:00:17PM +0800, Bean wrote:
> I think we can improve
> the test of (fd0) so that it won't appear in machine that don' t have
> floppy,

That would be nice.  But are you sure this is possible with biosdisk?  Perhaps
we need hardware access like Linux does (and even then, sometimes Linux gets it
wrong).

> or reset grub_errno in lvm scan code when error occurs.

This is analogous to the small raid fix I sent two days ago.  We really need
to do this anyway, since LVM scan can fail for multiple reasons and maybe the
volume group that failed has nothing to do with the one we need for boot.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


