Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NS12b-0007L7-J4
	for mharc-grub-devel@gnu.org; Mon, 04 Jan 2010 23:29:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NS12Z-0007Hi-6J
	for grub-devel@gnu.org; Mon, 04 Jan 2010 23:29:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NS12Y-0007Gq-Gh
	for grub-devel@gnu.org; Mon, 04 Jan 2010 23:29:06 -0500
Received: from [199.232.76.173] (port=52769 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NS0Ke-0006wH-RN
	for grub-devel@gnu.org; Mon, 04 Jan 2010 22:43:45 -0500
Received: from mx20.gnu.org ([199.232.41.8]:5006)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <richardvoigt@gmail.com>)
	id 1NRzJV-0005lO-Cw
	for grub-devel@gnu.org; Mon, 04 Jan 2010 21:38:29 -0500
Received: from fg-out-1718.google.com ([72.14.220.153])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1NRuLR-0003sH-V8
	for grub-devel@gnu.org; Mon, 04 Jan 2010 16:20:10 -0500
Received: by fg-out-1718.google.com with SMTP id 16so1666270fgg.12
	for <grub-devel@gnu.org>; Mon, 04 Jan 2010 13:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=e4l30KVw7jjVLTZ2QmVkBUeWTpGHQI1vQl7eIaitm0s=;
	b=blouMGt0Yq6NFxkG3ugUcMy7KfjL2+kDy5nZEMIoTdBYhU5Vwz18QNPcdaEm/cKKb6
	4m3YTTxpI0qifeRRPUVgHLetAS5M8wcglrBly/6JoSrmXtlRPAlRnJ1ePLhBwmC2zKeC
	8nlhY9Hq5jZ8MFGFw1whv5vReW25JqxfioA+w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=a6iPDNYXbXu9+n33veaFekhb438oPHhte1fIJYo6D01FXdeE6uKWVou5qTUuNl0mGA
	4h17KWLOawLs1euLtnZLSiikS0hzTWnhMlOZ4pkj5Z/jxWXsdUuf2phMM5GGC3Biqbb/
	rLrLb7M22AsnAjW1OiE7rbjyO7PL56T5usYic=
MIME-Version: 1.0
Received: by 10.239.151.74 with SMTP id q10mr1185468hbb.202.1262639946764; 
	Mon, 04 Jan 2010 13:19:06 -0800 (PST)
In-Reply-To: <4B40C73D.2010503@isaac.cedarswampstudios.org>
References: <d7ead6de0909010837k285d1a88tdee3d999d3cd57e2@mail.gmail.com>
	<20091224222923.GW12122@thorin> <4B389F6E.70902@gmail.com>
	<20100101113010.GA3692@thorin> <4B3F8FC0.3040004@gmail.com>
	<20100103161352.GA27698@thorin>
	<4B40C73D.2010503@isaac.cedarswampstudios.org>
Date: Mon, 4 Jan 2010 15:19:06 -0600
Message-ID: <2e59e6971001041319g648271e6i470362f84dc4a28b@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [RFC] Multiboot ammendment: non-VBE video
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
X-List-Received-Date: Tue, 05 Jan 2010 04:29:07 -0000

On Sun, Jan 3, 2010 at 10:35 AM, Isaac Dupree
<ml@isaac.cedarswampstudios.org> wrote:
> Robert Millan wrote:
>>>
>>> In this case color_info is defined as following:
>>
>> I'd appreciate if a native English speaker confirms this, but I believe
>> this should say "as follows" (same for the other instances of this
>> construct).
>
> "as follows" reads naturally to me, as a native speaker (also checked:
> online dictionaries mention the phrase "as follows" without saying it's
> specific to my area -- northeast U.S. -- so I think it's right to use)

+1 for as follows

>
>>> +@samp{framebuffer_palette_addr} contains address of array of
>>> @samp{framebuffer_palette_num_colors} following structures:
>>
>> There seems to be some word missing here.
>
> "the following structures"?
> "as follows" would also work well if "structures" isn't an important word to
> keep?
> wait, it's like saying "array of 3 following structures", each of the same
> type. hmm. "@samp{framebuffer_palette_num_colors} structures as follows"?

How about this?

XYZZY contains _the_ address of _an_ array of N structures which follow

>
> -Isaac
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


