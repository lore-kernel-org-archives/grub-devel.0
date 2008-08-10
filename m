Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KS7JT-0001MW-Kx
	for mharc-grub-devel@gnu.org; Sun, 10 Aug 2008 05:34:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KS7JQ-0001Jq-PT
	for grub-devel@gnu.org; Sun, 10 Aug 2008 05:34:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KS7JP-0001IF-Gm
	for grub-devel@gnu.org; Sun, 10 Aug 2008 05:34:07 -0400
Received: from [199.232.76.173] (port=45233 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KS7JP-0001I8-7n
	for grub-devel@gnu.org; Sun, 10 Aug 2008 05:34:07 -0400
Received: from aybabtu.com ([69.60.117.155]:36281)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KS7JP-0000tD-2M
	for grub-devel@gnu.org; Sun, 10 Aug 2008 05:34:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KS7Bc-0001TZ-7c
	for grub-devel@gnu.org; Sun, 10 Aug 2008 11:26:04 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KS7IH-0005CT-Pk
	for grub-devel@gnu.org; Sun, 10 Aug 2008 11:32:57 +0200
Date: Sun, 10 Aug 2008 11:32:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080810093257.GA19930@thorin>
References: <20080806195736.GA30755@thorin>
	<ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>
	<20080807102150.GB23424@thorin>
	<ca0f59980808070419n4500babfh4fc5a2016b4199d2@mail.gmail.com>
	<ca0f59980808071052h2c94ba23qa30057c934dd1545@mail.gmail.com>
	<20080807111714.2b1f36e9@gibibit.com>
	<20080807191230.GB4413@thorin>
	<ca0f59980808082134r786fe72fqef7a508fa7f5860a@mail.gmail.com>
	<489D7D7D.7080801@isaac.cedarswampstudios.org>
	<ca0f59980808090437j2c00c2d1v2f41402d425f569a@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808090437j2c00c2d1v2f41402d425f569a@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Sun, 10 Aug 2008 09:34:09 -0000

On Sat, Aug 09, 2008 at 07:37:02PM +0800, Bean wrote:
> 
> Hi,
> 
> The efi time service have time zone info, but pc cmos don't, although
> we can assume it's 0. But since pc is the platform for most user, I
> guess it's not very useful.

It wouldn't be hard to make update-grub gather time zone information from the
host system and put it in a variable in grub.cfg, or something like that.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


