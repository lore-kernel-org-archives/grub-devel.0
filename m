Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MpHpu-0004NP-Jm
	for mharc-grub-devel@gnu.org; Sun, 20 Sep 2009 04:31:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MpHps-0004Ln-S7
	for grub-devel@gnu.org; Sun, 20 Sep 2009 04:31:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MpHpo-0004JU-N9
	for grub-devel@gnu.org; Sun, 20 Sep 2009 04:31:56 -0400
Received: from [199.232.76.173] (port=48333 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MpHpo-0004JR-If
	for grub-devel@gnu.org; Sun, 20 Sep 2009 04:31:52 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:40974)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MpHpo-0003mo-4F
	for grub-devel@gnu.org; Sun, 20 Sep 2009 04:31:52 -0400
Received: by fxm1 with SMTP id 1so1746527fxm.31
	for <grub-devel@gnu.org>; Sun, 20 Sep 2009 01:31:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=OuP5b/krL88SRfO5rOddp9Q49ztY2WidcOmxppHfKJ0=;
	b=JJe3VChdLonTq/htRugNsaUkUvoDQi5yN99lE/FB7PmfhYmRNE/3NzGB0wZLF3FPLG
	ix++xp+VwsTZnCdC68TFw3nPj+0A/7+M7FvEZ1MQH97pRQZU5ACbyYevbefRdfWOJU9q
	RbrE+o7CkEt6Ack41KFDrX70NlFF0vhspC8tQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=gZv6BH1ybdpswWShGLoKklCCD5Hjuhvrr+8D1JPV4J0Rg+tCIlmB3dhRr9lcf1r+sC
	+c6JPJQLahdZuoeq3BhZ9WB7EvNtvnCXE7yk1HmsC17pt/NEHjmnRiA4SUpeQOE4HaVd
	3mmIOCdJEp3i9sRU9MfH0YnVmrJTgQYKTeCYc=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.231.13 with SMTP id d13mr3461730fgh.41.1253435509424; Sun, 
	20 Sep 2009 01:31:49 -0700 (PDT)
In-Reply-To: <2e59e6970909191155m638c523fg7540528f37223f12@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0909191145k7474fd01l12bf89ca94e15f68@mail.gmail.com>
	<2e59e6970909191155m638c523fg7540528f37223f12@mail.gmail.com>
Date: Sun, 20 Sep 2009 10:31:49 +0200
X-Google-Sender-Auth: 8d5c831961a46b57
Message-ID: <a5d587fb0909200131g4363ddedn5dd3d6a24d309c3f@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Sun, 20 Sep 2009 08:31:57 -0000

2009/9/19 richardvoigt@gmail.com <richardvoigt@gmail.com>:
> On Sat, Sep 19, 2009 at 1:45 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
>> Hello
>>
>> why does the menu system have a glyph drawing function?
>>
>> Is the one in font.c not suitable?
>>
>> Why are there two methods for returning text width and height, one in
>> gfx_region in pixels, the other in text_region in characters? Does
>> size in characters make any sense? There might be proportional fonts
>> or at least fonts of different size in the future.
>
> Pixels and proportional fonts are meaningless to a serial console.
>
So is element placement.

Thanks

Michal


