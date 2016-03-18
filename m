Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agnsq-0004mr-Oi
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 02:27:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agnsp-0004l8-7J
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:27:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agnso-0003FS-9J
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:27:39 -0400
Received: from mail-io0-x231.google.com ([2607:f8b0:4001:c06::231]:35331)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agnsn-0003Es-W7
	for grub-devel@gnu.org; Fri, 18 Mar 2016 02:27:38 -0400
Received: by mail-io0-x231.google.com with SMTP id o5so42458757iod.2
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 23:27:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=oxtkG6kUZX2uZDNL06VEFmnk01PfHHcL7Xy/4dchGaw=;
	b=fB8zX1hHIRhir8hFhrBA4aQaTPzOO/GLUAfeByxJ+TNVT23rutinEZXOkjcneuiONX
	AhIz1dF0Y7TkP4RMN3Q2HIAUTveIN8eQJuY4HlXCHkhyTPKSUlI8P29tKXJCQ7ntjTI7
	hySyy6/S/r8OEzpHWuq4TnIp4Zn5sKw0yGYoGqH915jAqgDZL11p1ayTbkUHRjc4K1iy
	K9jXOtpp6Ke29AYwl5U5eHjTszAasfh3NrEjxR6NStiiwWJZ0ft3g1WF8/nXi1J8HCc6
	sxliR+qR5b5IsFBgTQzWFQI0uGTmhu3A6J6qwBRpqKg+hyrUs7mrcd7mb+NNP/FQpMb1
	dHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=oxtkG6kUZX2uZDNL06VEFmnk01PfHHcL7Xy/4dchGaw=;
	b=T/J6bzx7nDtAt72zpCcDpEAoRMSjrI2sk4vRaGEtuUGX3m3lO0iE/pMyAtMCKE/blU
	RXslSTppJQbNdS6CZTegpQ4hNhJLklCME06e2P3i2778CHLv1kwXpTl2FpiYzcHu03jJ
	1vuqW7vXVq8q+NqfprlSVN5RgmQq16vvtLsJDGMc4FiOcU7CjjPflO2ygzJ3HmL8TtxU
	wGLbLBi/pYnRrSkvPjbOZseIABhMFW/29U/wjA6SNc8mNxJ6PHm2Q8pLx+wQqxr4v5nP
	3cDPdol87lm1+ic/ylXwVgA5DETbxPVQmQPfxPz0rk/2+mf/Q9qygx5cZF9LxjbWBAjz
	s1FQ==
X-Gm-Message-State: AD7BkJKjlp1xTpMK7il2tGVopCjjGQEcHfb4X7HiwgpCNRj05gqhtpjCQmn7c0uhSsIUrs8z6d3ThhIE9vwa+w==
MIME-Version: 1.0
X-Received: by 10.107.148.202 with SMTP id w193mr15773230iod.82.1458282457533; 
	Thu, 17 Mar 2016 23:27:37 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Thu, 17 Mar 2016 23:27:37 -0700 (PDT)
In-Reply-To: <87bn6c5ndh.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
References: <1458117324-5685-1-git-send-email-nikunj@linux.vnet.ibm.com>
	<CAA91j0VZ6oc4xjZQ_aP7zF3==TqUsdZtTPC=tJUnidBjsN6u7g@mail.gmail.com>
	<87h9g63ey5.fsf@abhimanyu.in.ibm.com>
	<CAA91j0XWFNL-ZrLOS2PkR0Kmbn=8Nji_Ju-YtzNgkyJZS8eLRg@mail.gmail.com>
	<87a8lxwrw7.fsf@abhimanyu.in.ibm.com>
	<CAA91j0ULT3brzX6uW8pm94eSNru37rdn9nnDpRfEkEj0rSVa_Q@mail.gmail.com>
	<877fh1wmwl.fsf@abhimanyu.in.ibm.com>
	<CAA91j0W_Z6=YpoS15X+8Ws7L4xb+wKW7C1Vd-69XzXPVMmCQFA@mail.gmail.com>
	<871t79wl04.fsf@abhimanyu.in.ibm.com> <56EAFE6C.2080701@gmail.com>
	<87egb85q9c.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
	<CAA91j0XSypwjchNxjBjrm9yK0VmjauPLCPxFfVQyVn5SMfGfoQ@mail.gmail.com>
	<87bn6c5ndh.fsf@abhimanyu.i-did-not-set--mail-host-address--so-tickle-me>
Date: Fri, 18 Mar 2016 09:27:37 +0300
Message-ID: <CAA91j0WqMERXqjJX7=FbmJP8M9gnGfbBPoO9MiE6wDbR6rrSSQ@mail.gmail.com>
Subject: Re: [PATCH] bootp: set is_def while processing dhcp ack
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Nikunj A Dadhania <nikunj@linux.vnet.ibm.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::231
Cc: The development of GNU GRUB <grub-devel@gnu.org>, mpe@ellerman.id.au
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Mar 2016 06:27:40 -0000

On Fri, Mar 18, 2016 at 9:08 AM, Nikunj A Dadhania
<nikunj@linux.vnet.ibm.com> wrote:
>>>>>
>>>>>> I wonder if anyone ever seen or used net_if_dhcp_server_name variable;
>>>>>> because net_boot sets interface name to card:dhcp, this actually
>>>>>> becomes net_card_dhcp_dhcp_server_name. Someone would sure have
>>>>>> noticed it.
>>>>>
>>>>
>>>> Please test attached patch. It sets net_<card>_dhcp_server_ip variable.
>>>>
>>>> We probably need to offer programmatic way to iterate through all cards
>>>> in CLI. But as long as you have single card with known name it should be
>>>> OK.
>>>
>>> So the variable net_ofnet_net_dhcp_server_ip is set now, although the
>>> boot does not proceed and bails out.
>>>
>>
>> There is misunderstanding. Of course you need to change your script to
>> actually use this variable. It does not magically set default server.
>
> Yes, i was expecting that setting *device=tftp,server-ip might do the
> trick.
>
> So I did following for picking up the server IP, and this works:
>
>     set net_default_server=$net_ofnet_net_dhcp_server_ip
>
> As you had mentioned, can we have a programmatic way ?
>

The above looks pretty much programmatic to me :)

That's more a policy question - how do you determine which
card/interface to use (remember, there could be any number of them).
As you come here from disk boot, you could define card name in
environment block as example.

