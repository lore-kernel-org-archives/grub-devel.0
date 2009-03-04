Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lehjs-0004iY-8y
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 22:25:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lehjp-0004iF-Vy
	for grub-devel@gnu.org; Tue, 03 Mar 2009 22:25:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lehjn-0004i3-IV
	for grub-devel@gnu.org; Tue, 03 Mar 2009 22:25:40 -0500
Received: from [199.232.76.173] (port=54147 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lehjn-0004i0-Aj
	for grub-devel@gnu.org; Tue, 03 Mar 2009 22:25:39 -0500
Received: from ti-out-0910.google.com ([209.85.142.185]:52094)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lehjn-0006zt-5X
	for grub-devel@gnu.org; Tue, 03 Mar 2009 22:25:39 -0500
Received: by ti-out-0910.google.com with SMTP id j3so3117167tid.10
	for <grub-devel@gnu.org>; Tue, 03 Mar 2009 19:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=UfSnh+pTJXmr3L8J2GVk/ZMMDWLLdg1E7mDH2ojDlNQ=;
	b=dr1M0HXpZNx2jvyWK68cEDtJAOwDgx+WzLvcAeRo4vYcV0TGNPxdQa8LzVjonCG85n
	GpuLsvcNE2AQYxRM6PhGTKqqdZgJqrKksUn5ZVvRbQQexbuOk8AMfWMlfabzy24aDnPJ
	uNMPXF28yaWW2iWjrUZRmE2OszEqo/VBXCt5g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=xNLjHuM19uqX7VcsiQ4TsTXVCLQ9rl5MU14eLp+oYOjJm46CUHdmHpkhrMx5h9GWFD
	m3SDARSdoMgtaoa3mA0JrQZeyIk5lwsf3ipECSn71RH3OOARP6onsWZK6cThUwKSxoKq
	/yuUi/AdLRICzZHZD3fTh2g3ptPIXPtnFaf4g=
MIME-Version: 1.0
Received: by 10.110.73.19 with SMTP id v19mr11468324tia.40.1236137135374; Tue, 
	03 Mar 2009 19:25:35 -0800 (PST)
Date: Wed, 4 Mar 2009 11:25:35 +0800
Message-ID: <ca0f59980903031925y4b29c9aen49d29363c75e2d7b@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [RFC] Support event handling in grub2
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
X-List-Received-Date: Wed, 04 Mar 2009 03:25:42 -0000

Hi,

Currently, there is no mechanism to support running command at a
specific event, such as, whenever a menu is selected, this makes it
difficult to implement functions like savedefault or password. I
sugguest the following model.

First, UI components register events, which is a subclass of named list:

struct grub_event
{
  next;
  name;
  event_list;
};

It then fires the event at apropriate time:

grub_err_t grub_dispatch_event (struct grub_event *);

Also add a command "event" to let user assign action to a event,
something like this:

event list [event_name]
event insert event_name command [arguments]
event remove event_name command

With this, safedefault could be implemented as:

event insert menu_select save_env default

-- 
Bean


