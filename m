Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KElzo-0004vj-NB
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 10:10:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KElzm-0004vd-Uc
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:10:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KElzm-0004vR-Lz
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:10:42 -0400
Received: from [199.232.76.173] (port=48632 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KElzm-0004vO-DO
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:10:42 -0400
Received: from aybabtu.com ([69.60.117.155]:32992)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KElzm-0008Gi-2e
	for grub-devel@gnu.org; Fri, 04 Jul 2008 10:10:42 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KElvk-0001HT-Pb
	for grub-devel@gnu.org; Fri, 04 Jul 2008 16:06:33 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KElz5-0000nh-4A
	for grub-devel@gnu.org; Fri, 04 Jul 2008 16:09:59 +0200
Date: Fri, 4 Jul 2008 16:09:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080704140959.GB2663@thorin>
References: <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost>
	<20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost> <20080704000829.GE4074@thorin>
	<1215135163.26019.44.camel@localhost>
	<ca0f59980807032349w600fba75ncf58f8302d0052cd@mail.gmail.com>
	<1215167690.26019.78.camel@localhost>
	<ca0f59980807040429m4ff58badta90063f22737097b@mail.gmail.com>
	<1215172834.26019.97.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1215172834.26019.97.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Fri, 04 Jul 2008 14:10:43 -0000

On Fri, Jul 04, 2008 at 02:00:34PM +0200, Javier Martín wrote:
> In the nearly eight years from ext2 release to the merge of ext3 into
> the kernel, some incompatible features were introduced in ext2 proper,
> like filetype and compression. Even now, with ext4 in development and
> merged into the kernel less than five years after ext3, incompatible
> features are being backported to ext2 like the lazy inode initializing I
> mentioned earlier. Those can hit us HARD.

So you're saying we should make our decisions based on the assumption that
Linux developers could be jeopardizing our efforts by introducing incompatible
features by surprise, without any coordination with us, and that distributors
are going to pass those features down to stable releases, knowing that they
break GRUB, and again without any coordination with us?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


