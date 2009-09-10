Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MlpFN-0004j9-06
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 15:23:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MlpFJ-0004id-Ju
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:23:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MlpFJ-0004iP-1J
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:23:53 -0400
Received: from [199.232.76.173] (port=35560 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MlpFI-0004iM-Uf
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:23:52 -0400
Received: from ey-out-1920.google.com ([74.125.78.147]:37363)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lars.curator@gmail.com>) id 1MlpFI-0003JT-Gw
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:23:52 -0400
Received: by ey-out-1920.google.com with SMTP id 3so169937eyh.34
	for <grub-devel@gnu.org>; Thu, 10 Sep 2009 12:23:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type:content-transfer-encoding;
	bh=PMC+02N11wfavqg6T7dlXxum//lJLyuG1VkXBpMNf/Y=;
	b=n9D0gPb8Ew58d5W9mXrbYwBWFZgcvJXBM41dJpPGd6eaI5tlD6kk7Vn8SSf/hgSL32
	IkmGdvHrx9j1jtmBEmMEXtd1csBR7l3BerAOHCcFubif3U3NXs31M5pMUivyorOy+Jy1
	9tDdeNUQeINQPO3PzTwSbYGgfY1j5MfapCzX0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=iuOxuOEvckVRkD7TNd12fLOZ5WmmDUP5S+R7uVC3io8LXCluouul9Ql2e388b1KvXk
	F1l4bmVQ4udSBmAIQMyu4Jt+lZNpV2rpMdQGhHQ/1biVu3wX1UOo+qYHCLy+hXiIkL0t
	61NTCEHUvqiq52VLLNzusNobKmfcgVaGNQ21w=
Received: by 10.211.144.7 with SMTP id w7mr2192736ebn.28.1252610630678;
	Thu, 10 Sep 2009 12:23:50 -0700 (PDT)
Received: from ?192.168.0.100? (dsl-roibrasgw1-fe81fb00-228.dhcp.inet.fi
	[84.251.129.228])
	by mx.google.com with ESMTPS id 10sm6360409eyz.22.2009.09.10.12.23.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 10 Sep 2009 12:23:49 -0700 (PDT)
Message-ID: <4AA95246.5010705@gmail.com>
Date: Thu, 10 Sep 2009 22:23:50 +0300
From: Lars Nooden <lars.curator@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090707)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>	<a5d587fb0909080114s3f914652va09dfec47df50101@mail.gmail.com>	<ca0f59980909080414y7b8fc815i6ad8a685af839af7@mail.gmail.com>	<ca0f59980909080737y862a847w229e1385df3f914f@mail.gmail.com>	<a5d587fb0909090353h5c2d059h42e66ab1efc0e86a@mail.gmail.com>
	<20090910191057.GC18736@thorin>
In-Reply-To: <20090910191057.GC18736@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: About menu interface discussion...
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
X-List-Received-Date: Thu, 10 Sep 2009 19:23:54 -0000

Robert Millan wrote:
> I'd just like to mention that this isn't really good timing for such
> discussion ... keep in mind my lack of participation doesn't imply
> implicit approval.

+1

> When the time is right...

When is the anticipated release of 1.97?
("When it's time" is an answer, too)

If it's not too far in the distant future, the interface can be
addressed in earnest after the release.

Regards
-Lars


