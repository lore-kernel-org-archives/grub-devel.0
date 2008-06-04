Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3k01-00012f-0Q
	for mharc-grub-devel@gnu.org; Tue, 03 Jun 2008 23:49:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3jzz-00011p-2u
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:49:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3jzx-000119-Hk
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:49:18 -0400
Received: from [199.232.76.173] (port=47525 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3jzx-000115-25
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:49:17 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:6464)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K3jzw-0003OE-Gp
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:49:16 -0400
Received: by ti-out-0910.google.com with SMTP id u5so791191tia.10
	for <grub-devel@gnu.org>; Tue, 03 Jun 2008 20:49:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=GqXsL4XIlqbu8spT/A2HrSFDZBJ9o/OqcqbAg2mkRDM=;
	b=SFmvEsqCefw9/Q5BBuRshAdxjEMtsdKwrsMxGfH2I8hG1fIshdWWCTqtGF4p0C4UJxXjIjoo1B9mCW8VWA9msEU3Zs4yzaeRXJAWx14ewCkHlhN/iBPLRRs/7w0KpfnwNFkwBG9oY1plqUWazOIAPNTrvEsZdVH/MBZL9QD/y0E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=DcpsMPvhcQ1567lagKJkqSG1cQaa+RcW+o2RNKcTbZLVIIBj5H42lhsq5KQvwTQvrxa8j9dI2K1uh96ciaZmWmkIxhr6jvyxJj2jIobkrdFzwCYCfrNG4UDO9huF09SfTDkRvjkRLCfZpd5QFXTsMcz1eM8yS+DqqIRL9c7xS64=
Received: by 10.110.8.5 with SMTP id 5mr1889572tih.3.1212551354384;
	Tue, 03 Jun 2008 20:49:14 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 3 Jun 2008 20:49:14 -0700 (PDT)
Message-ID: <ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
Date: Wed, 4 Jun 2008 11:49:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080603210925.GA10712@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Environment block support for grub2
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
X-List-Received-Date: Wed, 04 Jun 2008 03:49:19 -0000

On Wed, Jun 4, 2008 at 5:09 AM, Robert Millan <rmh@aybabtu.com> wrote:
>
> I've been thinking a bit more about this, and I think it should be
> possible to solve the problem at hand without extending the existing
> framework.  I'm concerned about finding a solution that is as simple
> (and small) as possible.
>
> Do you mind waiting a few days?  I'll send a proposal tomorrow or so.

Ok, no hurry.

-- 
Bean


