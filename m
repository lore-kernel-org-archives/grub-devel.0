Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GCxvM-0004Dp-7D
	for mharc-grub-devel@gnu.org; Tue, 15 Aug 2006 08:21:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GCxvL-0004DS-1H
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:21:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GCxvJ-0004DG-Mt
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:21:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GCxvJ-0004DD-He
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:21:33 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GCy1L-0007UO-Fo
	for grub-devel@gnu.org; Tue, 15 Aug 2006 08:27:47 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 8BFB13C79B02D
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 16:29:04 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 58FB33C79AFEE
	for <grub-devel@gnu.org>; Tue, 15 Aug 2006 16:29:04 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 15 Aug 2006 14:21:31 +0200
User-Agent: KMail/1.8.2
References: <44D2DA8F.7030300@intel.com> <200608102116.00251.okuji@enbug.org>
	<87irkyhr66.fsf@night.trouble.net>
In-Reply-To: <87irkyhr66.fsf@night.trouble.net>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200608151421.31562.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.382325, version=0.17.2
Subject: Re: EFI disk probing problem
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
X-List-Received-Date: Tue, 15 Aug 2006 12:21:35 -0000

On Saturday 12 August 2006 18:09, Johan Rydberg wrote:
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> > I don't remember precisely, but I think I only added disk devices but not
> > partition devices. On your system, don't disk devices as well as
> > partition devices get enumerated?
>
> I'm not 100% sure about this, but I think EFI does not have to add a
> disk device node if there is only a single logical partition on the
> disk.

Maybe you are right. I hope Mao will comment on this.

Okuji


