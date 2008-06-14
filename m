Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7aol-0002on-7y
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 14:49:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7aoj-0002oA-I3
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:49:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7aoi-0002na-1C
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:49:37 -0400
Received: from [199.232.76.173] (port=46717 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7aoh-0002nT-QR
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:49:35 -0400
Received: from aybabtu.com ([69.60.117.155]:51152)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K7aoh-0003P7-IE
	for grub-devel@gnu.org; Sat, 14 Jun 2008 14:49:35 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K7ame-0001GH-DK
	for grub-devel@gnu.org; Sat, 14 Jun 2008 20:47:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K7ao3-0006QF-QL
	for grub-devel@gnu.org; Sat, 14 Jun 2008 20:48:55 +0200
Date: Sat, 14 Jun 2008 20:48:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080614184855.GI5636@thorin>
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
	<1213372559.29669.14.camel@dv>
	<ca0f59980806131005u7f2c375uf5d536e297598af6@mail.gmail.com>
	<1213388057.21899.20.camel@dv> <20080614114344.GB5636@thorin>
	<ca0f59980806140917k53181c54ld00df1847015098d@mail.gmail.com>
	<ca0f59980806141032y354f48d2o4aab4655285b2157@mail.gmail.com>
	<20080614180630.GD5636@thorin>
	<ca0f59980806141129x4d3cdd16q242159a8dd931d78@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806141129x4d3cdd16q242159a8dd931d78@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Sat, 14 Jun 2008 18:49:38 -0000

On Sun, Jun 15, 2008 at 02:29:13AM +0800, Bean wrote:
> 
> Hi,
> 
> grub_fshelp_map_block is used to map a fs block to the one in journal.
> grub_fshelp_read is added a few days ago to fix a mapping issue. These
> two function are only used by journal.

Ah, I think I was confusing it with grub_fshelp_read_file()

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


