Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9lvw-0007qs-83
	for mharc-grub-devel@gnu.org; Tue, 01 Jan 2008 13:33:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9lvu-0007qn-FA
	for grub-devel@gnu.org; Tue, 01 Jan 2008 13:33:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9lvt-0007qD-2z
	for grub-devel@gnu.org; Tue, 01 Jan 2008 13:33:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9lvs-0007qA-T4
	for grub-devel@gnu.org; Tue, 01 Jan 2008 13:33:44 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J9lvs-0003eK-Hx
	for grub-devel@gnu.org; Tue, 01 Jan 2008 13:33:44 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J9lvn-0002za-A1
	for grub-devel@gnu.org; Tue, 01 Jan 2008 19:33:43 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J9lvL-0003Cw-39
	for grub-devel@gnu.org; Tue, 01 Jan 2008 19:33:11 +0100
Date: Tue, 1 Jan 2008 19:33:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080101183311.GA12265@thorin>
References: <471E4628.9030706@t-online.de> <20071118112737.GB16674@thorin>
	<474202DA.4010001@t-online.de> <47790D50.4060000@t-online.de>
	<20080101111652.GA8608@thorin> <477A77D9.9020607@t-online.de>
	<20080101174434.GB3440@thorin> <477A8078.60901@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <477A8078.60901@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Fix eisa_mmap evaluation, add memory existence check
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
X-List-Received-Date: Tue, 01 Jan 2008 18:33:47 -0000

On Tue, Jan 01, 2008 at 07:03:36PM +0100, Christian Franke wrote:
> >
> >Ah, ok.  Have you verified that this is so?  (setting debug=mem variable
> >during init might help on that).
> 
> Yes. During testing, I temporarily added some diagnostic output. The 
> function compact_mem_regions() works as expected.

Ok, if nobody has an objection, I'll check in the last patch sent by Christian.

The memory check would probably be nice as well, feel free to send in a
separate patch for that.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


