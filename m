Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kang4-000138-VB
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 04:25:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kang2-00012u-PW
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:25:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kang1-00012f-DM
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:25:22 -0400
Received: from [199.232.76.173] (port=36143 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kang1-00012c-3u
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:25:21 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:36725)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Kang0-0007IN-Kq
	for grub-devel@gnu.org; Wed, 03 Sep 2008 04:25:21 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1640010tia.10
	for <grub-devel@gnu.org>; Wed, 03 Sep 2008 01:25:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=aHXc73kLdsFZIoFS4ZXI//TEZqK0Oc+B8N2a3qUpzqE=;
	b=f85zbnRw93Tja6fwh/rW+1hYeztS1qLSv/+UbMQ3lW5UcJEdOWuTw1+1SrCPA61cSQ
	FRzWtw16gXu0he6FOiP2SofGa4XkOBaYpb9EVInhgWifOu8KirzMTn6+QhsO7Xmj7oq0
	lkcuKJyTjjVxmy+L3u1dJo/IrjPHsCtoDq3P8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=vFufslRNwwrISL1wu4Rnpk26HXeEB7lqVJbdWB8wnvovY+iFqRLFhUWEeo/lobkIfM
	wA2ONtVRfkxUpxHRfkAeeWcpoOgh5KsRkK5p+W/sjoP6g9AfgtIw5aUK3xA8H6vfT5lO
	5X6Q//8IvzsLCdtIfrzjNAw1JrOnr9d1YDXbI=
Received: by 10.110.14.12 with SMTP id 12mr10920409tin.19.1220430312432;
	Wed, 03 Sep 2008 01:25:12 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Wed, 3 Sep 2008 01:25:12 -0700 (PDT)
Message-ID: <ca0f59980809030125n46c3ba6ao40169d1150b27163@mail.gmail.com>
Date: Wed, 3 Sep 2008 16:25:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <62F4EE6C50AF480CB6A355CDE1B0A632@WINSERVER2008>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <62F4EE6C50AF480CB6A355CDE1B0A632@WINSERVER2008>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Can LUA e coming with future Grub2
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
X-List-Received-Date: Wed, 03 Sep 2008 08:25:22 -0000

On Wed, Sep 3, 2008 at 12:56 PM, y.volta <y.volta@gmail.com> wrote:
> For the Grub2 internal script engine, yes, it is little. but need more work
> to be improved. About the size, i think, Lua can be a replacement if this
> lua.mod is available at runtime. at the same time, why not load gziped mod
> file from disk? this will reduce the size of lua module: 100,436 bytes ->
> 49,766.
>
> But the benifit of using Lua, i think, is for graphic menu. the gfxmenu uses
> a strange script engine, it is hard to learn for a common user; but the Lua,
> it is easy. ;-)
>
>
> So, it is good to have lua support in Grub2.

Hi,

In my suggestion to split normal mode, the script engine is separated
and can be replaced, as long as they export a certain interface that
return information like the menu items, etc. But now, I'm waiting for
the handler patch, as it's the basic of the new model.

-- 
Bean


