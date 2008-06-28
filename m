Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KCSVx-0004Ws-9x
	for mharc-grub-devel@gnu.org; Sat, 28 Jun 2008 00:58:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KCSVw-0004Wn-6R
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:58:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KCSVv-0004WX-K5
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:58:19 -0400
Received: from [199.232.76.173] (port=44872 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KCSVv-0004WT-HG
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:58:19 -0400
Received: from po-out-1718.google.com ([72.14.252.159]:11869)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KCSVv-0006N9-9E
	for grub-devel@gnu.org; Sat, 28 Jun 2008 00:58:19 -0400
Received: by po-out-1718.google.com with SMTP id c31so1846304poi.1
	for <grub-devel@gnu.org>; Fri, 27 Jun 2008 21:58:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=o0fJUqrhAEqCn0MThul7jUPLZoMEDFjtipzXcnVK4GY=;
	b=RTCfUtqaO6en7EyytWxphBgkRkKfHx9Wa3/VrF0z7JnbqRMGQk8IB+T+2zFWltZECZ
	3OXAgllE1ah9apJn3lQw5YzZtYw/Ka51glPQAJgW8hC4NNnFOOqAJHknAy2SsLEFp25V
	U+sTwHuVcqVgfomoJ+9/TUBjLYEbRbPokx6Bo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=srP19VVet0TV0EeLknzOm7zF9PGMstxxh+SKAj7XEGfC1AEIXS8gHzb3ZxYvf7GgEp
	vl5ErDBVlN4jmAi+WxfA8Dfv4MhJ/Tql/JwSRDDUj5DD5Lj7o2SM+bkOyfDRpIT4jGtQ
	HdiinH3ApYHY6T1+yqILRyTv0Xau+OyD3QTvM=
Received: by 10.110.84.2 with SMTP id h2mr2119444tib.47.1214629097383;
	Fri, 27 Jun 2008 21:58:17 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 27 Jun 2008 21:58:17 -0700 (PDT)
Message-ID: <ca0f59980806272158g1221d360o3c447bf459c4f8e4@mail.gmail.com>
Date: Sat, 28 Jun 2008 12:58:17 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1214601899.9513.58.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1214601899.9513.58.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC PATCH] Sector 2 of non-embedded core.img: write early or
	patch later?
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
X-List-Received-Date: Sat, 28 Jun 2008 04:58:20 -0000

On Sat, Jun 28, 2008 at 5:24 AM, Pavel Roskin <proski@gnu.org> wrote:
> I tend to prefer the later ("write early") approach, but I'd like to see
> some feedback before I commit it.

Hi,

The problem of write early is that it changes the target image before
verification is made, so if verification fails, the change remains.
This is generally not a good practice, we should not touch core.img if
it can't be embedded successfully.

-- 
Bean


