Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jF696-00023C-Uc
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2020 21:08:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57936)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jF694-000235-1w
 for grub-devel@gnu.org; Thu, 19 Mar 2020 21:08:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jF692-0005bH-Iu
 for grub-devel@gnu.org; Thu, 19 Mar 2020 21:08:17 -0400
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035]:51849)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jF692-0005au-3R
 for grub-devel@gnu.org; Thu, 19 Mar 2020 21:08:16 -0400
Received: by mail-pj1-x1035.google.com with SMTP id hg10so1766420pjb.1
 for <grub-devel@gnu.org>; Thu, 19 Mar 2020 18:08:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:to:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=Q3waoIPamE5+zIHhfjOqKCGQYYnygL0A1Z1U1YKj8Uk=;
 b=IcFzEAjTF/oXgifa3RAO6S8gkt3TN1Q584z6RtXWWX3WiiJ4uRR/CZSFbeO2sHTHuC
 +PUhoU/LXgs4vONn2NC7Ie0EGFGN3vthosYXDIyQLM4sAmF/nKQHxZFNfyR2Oq9Ck6iM
 +lirc+lYhaFyUBUgkgYGIiGOLv5Apgtylbq6wlWzGxaSMnAP0lAs3+MiJ7dZ8xeY11tF
 e4OJWSd14OWKavmk2D7S41XOgYfVL38bEDQ01yo3IVQOzzdG+u32om+SmDAVkmZYcZ+/
 F0MuBs0ecNUYwGsFWYVCl2dhU2JO7zNeaMDHadzMIG+P8VC1KI6pbcJjTMwVADxg3CqY
 8FaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:to:references:from:message-id
 :date:user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=Q3waoIPamE5+zIHhfjOqKCGQYYnygL0A1Z1U1YKj8Uk=;
 b=SxKzRFCKJQn2ICpqC/WZwOtoo3a7LM2/WzZpqMZ4TLNxIHoUZfjHNhGDHJcR/LaM4z
 TLJRdG03Qs4Te0JBWvkazEqRDW+oe5S3zPaSweiSgZUTMQGm5BCcjdsvOPmRsDqqP+5T
 vt7z23+Z3TPkodUffUpjMDCp1SwvPClm3bgP9L9ZrwWI7sG4J1UbWyplI0sfcqOcxFD/
 rZn+t5biNlJ1oLV/Or8S5nBLGWq0eBo/TI6k8yr/y/7gDxn/Pjpt5RWqpUohTysgjCfF
 BvsEwldw0+nR/d2qsNlYVz6GrcbKZ5MGBBbzZ3oLElPzjC5idTlnVjzXeEBl0i1UaMnf
 4nag==
X-Gm-Message-State: ANhLgQ2aILLMFOmLwXnCahycdCYxv9KfkHNNOqQdm69hJa3brtalXfUB
 2Ub4+v/XpLl7I+/Lge3HWQQ=
X-Google-Smtp-Source: ADFU+vswh6DZAKVqDXQoJkNFeQmChaX0OXjso7V8Ik/DDIcVy5a9bh2W2aeod21ECq78T0MzZNAf+A==
X-Received: by 2002:a17:90a:b94a:: with SMTP id
 f10mr6588364pjw.62.1584666494716; 
 Thu, 19 Mar 2020 18:08:14 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id y131sm3748777pfb.78.2020.03.19.18.08.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 19 Mar 2020 18:08:14 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: are posix-shell-compliant continuation lines valid/supported, or
 not, in /etc/default/grub ?
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Dimitri John Ledkov <xnox@ubuntu.com>
References: <e79db980-de26-ddba-0807-f0f9d5b0864a@gmail.com>
 <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <045c36fa-2574-e2af-00c4-5b77ef59363f@gmail.com>
Date: Thu, 19 Mar 2020 18:08:13 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <CANBHLUjgZ90OauaNs+uZS8Ck2kC20SSqjiZR1=xU=tLxZOAMZQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::1035
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Mar 2020 01:08:19 -0000

hi

On 3/19/20 5:57 PM, Dimitri John Ledkov wrote:


> What is the bug number there?




https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1868138



>  In general, we advise to customize via grub.d drop-in files instead of modifying etc/default/grub file itself.



Sure, that's fine as advice.  Fwiw, it's different for different distros.



Declarations that using posix-compliant continuations is "highly unusual abuse of POSIX shell semantics" is a different matter.



Changing/breaking behavior in managing valid/working grub configs, and rationalizing it by "I do not see a need to support it"

 is ... unhelpful.



Particularly if Grub project/devs say that its usage *is* OK & compliant.  Which is why I asked _here_; and, iiuc, seems that it *is*.



Grub's stability, reproducibility and portability are critical.  It all works great, particularly when the excellent docs are followed.

Happy to take ongoing conversation to the bug.




