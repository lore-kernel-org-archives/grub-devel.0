Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbWeE-0001Do-Cy
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 05:31:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbWeB-0001BL-Bi
	for grub-devel@gnu.org; Thu, 13 Aug 2009 05:30:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbWe6-000168-0v
	for grub-devel@gnu.org; Thu, 13 Aug 2009 05:30:58 -0400
Received: from [199.232.76.173] (port=54933 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbWe5-00015n-IN
	for grub-devel@gnu.org; Thu, 13 Aug 2009 05:30:53 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:62710)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MbWe5-0004dI-47
	for grub-devel@gnu.org; Thu, 13 Aug 2009 05:30:53 -0400
Received: by pzk35 with SMTP id 35so537557pzk.24
	for <grub-devel@gnu.org>; Thu, 13 Aug 2009 02:30:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Ktp4po7pKxYV7NY/obLE/x28dNx+p9mBqQVBi4Vg1jA=;
	b=RjIIIVf+i6DPWEGIzXwUkf9Xl+FsNMFef65vl6KLgyfVBxz8GSaoXNs8V6iYCDbSwo
	UT9QXozLFI7vf+fvhRM1EMxbaBzX/PS8QVDfouaBwWfFcw/U88FUDjsLK1/atCj9Pdm1
	ZnwVCnK+ej/D8vFXxlmV7mEWeMfpLm6gfP8oY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZrIWydH6h0+ET9hjl3vGrRFahT8NT8xGSDuwKyDyYHBmR+nJQFnK8Ztb7CDycID/0O
	UNUn7akpd6XKtvX945zSXYU059yoG9LL0EN4dcthyBzzY0CNpPsqdjio2AhIkuzI4COM
	i+7WH/Q+T1l7F72qQ3p+treB6lvFdnAuIgt4g=
MIME-Version: 1.0
Received: by 10.115.135.40 with SMTP id m40mr842422wan.142.1250155851903; Thu, 
	13 Aug 2009 02:30:51 -0700 (PDT)
In-Reply-To: <d7ead6de0908121312u602c1e13i95551ed63054667d@mail.gmail.com>
References: <20090812231214.2f6ecac3@shiva.selfip.org>
	<d7ead6de0908121312u602c1e13i95551ed63054667d@mail.gmail.com>
Date: Thu, 13 Aug 2009 15:00:51 +0530
Message-ID: <5277f7fa0908130230w3e307b85q7f4c4d1605a60af5@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Is it possible to boot Syslinux com32 module from grub2 ?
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
X-List-Received-Date: Thu, 13 Aug 2009 09:31:00 -0000

On Thu, Aug 13, 2009 at 1:42 AM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Wed, Aug 12, 2009 at 7:42 PM, J. Bakshi<bakshi12@gmail.com> wrote:
>> Hello list,
>>
>> HDT (Hardware Detection Tool) is a Syslinux com32 module designed to display low-level information for any x86 compatible system.
>>
>> HDT runs directly on the SYSLINUX bootloader. So it doesn't need to boot first into an operating system like DOS, linux or Windows.
>>
> Which information exactly does it show? We have few different commands
> for different hw information
>> Is it possible to load this module through grub2 ?
>>
> It's not currently possible but quick look shows that it's under
> GPLv2+. Check that the files you need are under GPLv2+ (E.g. have a
> statement "or (at your option) any later version" and feel free to
> port it to grub2.

Hello,

HDT is really a must to have collection in the tool collection. It
does not need to load an OS to collect info of your H/W. you can know
more from  http://syslinux.zytor.com/wiki/index.php/Hdt_(Hardware_Detection_Tool)

Rather than porting, I like to boot it from grub but it is a syslinux
module and I don't know if it works at all. Can I use the chainloader
to boot syslinux and let it do the rest of the thing ?


