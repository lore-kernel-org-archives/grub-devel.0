Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNw8K-0001dW-Ll
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 17:26:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNw8I-0001ZO-Rf
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:26:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNw8E-0001OF-QG
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:26:10 -0500
Received: from [199.232.76.173] (port=52837 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNw8E-0001Nw-KC
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:26:06 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58748 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NNw8E-0007QQ-94
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:26:06 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNvpv-0000AR-VT
	for grub-devel@gnu.org; Thu, 24 Dec 2009 23:07:12 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNvpv-0003Kc-7I
	for grub-devel@gnu.org; Thu, 24 Dec 2009 23:07:11 +0100
Date: Thu, 24 Dec 2009 23:07:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091224220711.GR12122@thorin>
References: <20091222170208.19290@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091222170208.19290@gmx.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: How to install grub on fakeraid (raid 0) which spans 2 TB?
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
X-List-Received-Date: Thu, 24 Dec 2009 22:26:11 -0000

On Tue, Dec 22, 2009 at 06:02:08PM +0100, "André Heynatz" wrote:
> I wanted to install Linux, then create the data partition with
> Win XP SP3 Disk Management Tool. The Linux install failed
> because Ubuntu wanted to install GRUB1 which is not part of
> the install CD. I wonder that Ubuntu uses GRUB2 at all at the
> moment because the FakeRaid support is still lacking which was
> known before release (a severe regression).
> However, I *managed* to install GRUB1 manually by following the
> steps in:

>2TiB disks on Windows is a no-go.  In theory it'd be possible to support
legacy OSes using a variety of workarounds, but Microsoft, in their
infinite wisdom, added checks in their bootloader and OS kernel with
requirements that are incompatible with each other.  The only disk
layouts that will satisfy both are always limited to 2 TiB.

(Yes, they actually have code in ntldr/bootmgr whose plain removal
would make your setup work)

> What can I do now?

The fix is trivial, but without the Windows source code we don't have
the freedom to help you.  I suggest you get rid of this proprietary OS,
or if that's not possible, install a plain GNU/Linux and use a virtualization
system like KVM or VirtualBox for your legacy compatibility needs.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


