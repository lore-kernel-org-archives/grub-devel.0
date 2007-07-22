Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICcJK-0004Hd-Jt
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 10:21:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICcJI-0004HK-JQ
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:21:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICcJG-0004H8-7o
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:21:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICcJG-0004H5-1j
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:21:22 -0400
Received: from mu-out-0910.google.com ([209.85.134.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1ICcJF-00009I-LX
	for grub-devel@gnu.org; Sun, 22 Jul 2007 10:21:21 -0400
Received: by mu-out-0910.google.com with SMTP id g7so1682127muf
	for <grub-devel@gnu.org>; Sun, 22 Jul 2007 07:21:19 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=U40bhinzods6ibL+mdjRQVwmbFCEyfYTY7JXWFxRPRYgCGZkzW25M2ACgsfntdSAnmNLsJtARQ0bA1LKBQGY960AxMYctQxJAgcLRRINwsoFE7q1aOK53Mv6VgRnpaL5BEJTOb8mHwIy91pVoU3L8x4+b+sfgQMIBqDl42qtsuY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AHexw0MyicyZTFjEL65F5pz5MuFBzzbrckUJObv+u1GvrfwNXPK97t5yH4Uc6yiNsZ9tDBrXwSoJk4LLDH3EFUQVpeWuBYc/d0CXEe/MwFm/H3+Np5evK8fG54aY9YAViVodCAdtjEtpJx3BX3fYstRftdNYKj55jPFgbLWL+7o=
Received: by 10.82.134.12 with SMTP id h12mr1493707bud.1185114079691;
	Sun, 22 Jul 2007 07:21:19 -0700 (PDT)
Received: by 10.82.105.14 with HTTP; Sun, 22 Jul 2007 07:21:19 -0700 (PDT)
Message-ID: <d019d53c0707220721r123648efyd751a2602c71adb7@mail.gmail.com>
Date: Sun, 22 Jul 2007 19:51:19 +0530
From: BVK <bvk.groups@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46A4B040.6070404@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <46A4B040.6070404@gmail.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: multidistro grub2 idea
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
X-List-Received-Date: Sun, 22 Jul 2007 14:21:25 -0000

On 7/23/07, adrian15 <adrian15sgd@gmail.com> wrote:

> I think that if grub2 is going to have scripting and so many new
> features we should take advantage of them and change the way computers
> do boot.
>
> #1) All Linux installers should set or reuse a ext2 partition next to
> the windows one as a /boot one where grub2 is installed.
>
>
> What are your thoughts about this idea?
>

Can't grub2 merge menu.lst files from all grub2-readable partitions
and generate a menu dynamically? I dont know, but does this require
grub2 to load *all* filesystem modules on boot-up?

-- 
bvk-chaitanya


