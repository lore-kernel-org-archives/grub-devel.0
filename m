Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kWjMW-00054H-JZ
	for mharc-grub-devel@gnu.org; Sun, 25 Oct 2020 12:59:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34862)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1kWjMQ-00052b-Uf
 for grub-devel@gnu.org; Sun, 25 Oct 2020 12:59:14 -0400
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f]:41550)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bruce.dubbs@gmail.com>)
 id 1kWjMP-0005fj-9g
 for grub-devel@gnu.org; Sun, 25 Oct 2020 12:59:14 -0400
Received: by mail-ot1-x32f.google.com with SMTP id n15so5978563otl.8
 for <grub-devel@gnu.org>; Sun, 25 Oct 2020 09:59:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=to:from:subject:message-id:date:user-agent:mime-version
 :content-language:content-transfer-encoding;
 bh=OAK63lys+3FShnHzl+eUkKpmeXAZBUct5eeXyI4Qcp8=;
 b=AO/Bf513zcp694BLVdvL+yjH4Gm+rslsqsp+R1NY4qI3BDUOB0BGOX1xfiFMAd9afw
 O7ArTqKWP89cRdJ1Kp4hSR2efpUABMQzQJR3WfumWH/TIxBeZdhw6sNGgWbPy5FWQxKg
 Y9G1j9LID/LkuKmhYGAnv1/NfpcDHrlTNaRE0FyskILvOywIxQrRKhXOVaGCFGI8Py30
 SV9YkmxxswwF4lZ2yVMNjWxeiUYbTDt6/5gsf+I/TC/IXR0Xa/ZKv527DN8tnDG8Jh6g
 fJintfAl0h3aH1p4MxJGiiDULoc5CJqUiZQPy/iyHb+e5ZIb0yPLg6IkME2999LjHFF8
 y19A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:to:from:subject:message-id:date:user-agent
 :mime-version:content-language:content-transfer-encoding;
 bh=OAK63lys+3FShnHzl+eUkKpmeXAZBUct5eeXyI4Qcp8=;
 b=oiCsc8rveyg+pT83FyfLdT3rLuhZve4S6OvBcFUVls7TYzM9HQfNEurTjk81BHioBX
 PY00ik186JgMnKeNhwfZCo8VypvZtv9n3ChRwVoN9PTYSXnwyr/PAdBIorBvzhf63HAM
 RIH8i/K9X3w3wFbQkOgfdHhz3dptbnc1gSmOn5W65EnWWubS9UC1xvkwb9bp9kd5pMyk
 Vqyoj8y7sBLAS1F8mNt27SMF7QVtJEDy2H2vt0AjyFEXDw6dbhOTAJEQvRyGFYaocR4K
 VoAMhr54PkmDocWXElLcHYgoBo6kZnTrzXKcdCY3iVFSxkoLN3dLAxwsIrjwS10v18kr
 ti2A==
X-Gm-Message-State: AOAM533VPJ6kYXd2zyX81tD6KuV+8pVD0grb0/afoSUiePAausjxnBG/
 q6Ia1ii/bW02sjLQ45HWSsSBqDPIHzk=
X-Google-Smtp-Source: ABdhPJw9gR+2C8rXI7vGsJslIzcNootBzOSHW1WkjL3mH+E/Xyl1DPIytkmVl+r8+IXGWSV1wziuSg==
X-Received: by 2002:a9d:3b84:: with SMTP id k4mr11398574otc.4.1603645151606;
 Sun, 25 Oct 2020 09:59:11 -0700 (PDT)
Received: from [192.168.0.91] (cpe-70-123-227-116.satx.res.rr.com.
 [70.123.227.116])
 by smtp.gmail.com with ESMTPSA id 33sm2043542otr.25.2020.10.25.09.59.10
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 25 Oct 2020 09:59:10 -0700 (PDT)
To: grub-devel@gnu.org
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Subject: GRUB release schedule?
Message-ID: <dbd63b0f-5440-f81c-1f99-b470e5e2947c@gmail.com>
Date: Sun, 25 Oct 2020 11:59:07 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::32f;
 envelope-from=bruce.dubbs@gmail.com; helo=mail-ot1-x32f.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Sun, 25 Oct 2020 16:59:16 -0000

Is there a release schedule for the next stable version of GRUB?  It 
would help for planning purposes.

   -- Bruce
      LFS

