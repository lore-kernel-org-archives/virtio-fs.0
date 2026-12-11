Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018143;
	b=dh0AJ8Urz4YV0oB/ivYX+SWMmXUv10EA2XmSsjVnfl7tBQmJygHoMGsPQAceMX34p3nS
	 UdHIh3JqDCABq5dfWDR837hDJvSJBKJ9BVHqgtJS62QUVq4uNLt3Md7Q19UcE5P6rEonH
	 j2NCMwChoUjJ1T1hOQIjpLZSbFFUIgSKI62TJDu9O4nRGY5e/eFz7SuJde9iC7tAykQ58
	 ZmDGD2HtL5IyjUGMsXFDo+dStHsqhlF203rqs3l/VuoAXRks891uTRtFuP68FKoFDz35u
	 vp7jWPRRXG+ueCM9u104ypjZvP/L0gHb4i79XuI4PBXhqJqEVlDVnf2a0lUZribSb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
	b=gaQHPx77unPYkBe988kgbR6ygfhnONY3QFSB9tBE4piFhUCREjgaM8qG61zUoa8kGuYE
	 aIzD206s0mi2zlr74xq7dZoBeEbXvSTLBsQYipZegh/opDoTS3z0CwNBUOzLwyccEfC9u
	 kwmAmugc1gnhbhEjHBEPKH8GjHLJmsPrteMkGi+DH0KYj7VFbF+VLl90M3NFUfp/okilX
	 HjnZ5vDrTh1WhLmVYluip2EfP4ntqcWwlWwvW/zxQHoHfueBoYAvA3j9I5vZS1cm0PuuS
	 ibaHJV53FVVQfntApVt2TiC98BzQX8gLG7+X2qwVzkROe/RLw+LA908BDDBhjWY33/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPjxxyYs;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E83606A329
	for <virtio-fs@lists.linux.dev>; Fri, 11 Dec 2026 19:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E83606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPjxxyYs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so949643f8f.3
        for <virtio-fs@lists.linux.dev>; Fri, 11 Dec 2026 11:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018141; x=1797622941; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
        b=rPjxxyYs1adrgtdhqTy3Gh+wuE2Eh0GDgqlVsBDOA9teHVpcuSE8k4Bn5quvXJcxbl
         pHRdCai2msE/2/K3SyTmNKH7lu845f7gVupAYhIiKq547zQ2FB6oz3qIBrLXnAkmXOTa
         7HlnO66MApJh2JTkch7n1YtAEf8+L7V0M7t6Rsc6QiZ6uyYf0lqw8zb1mnfzxIE4U7Ps
         3ebKaXwN9Go/5ZCiYzSr4++WRmvUH/+UkL7iF/gdnQj/qFjVlXq/qKLGb3bzKtSvQVIP
         Lb5odXy4zcJO9jkxUhQwyXM61zaCs1mq+hyk5QGcU7b2g2y98BQRBuDLyC+mK9kBhhvJ
         JVvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018141; x=1797622941;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LcgIdMCOeqPeusZcKY6FCQcGifJtC6RQvoktsCEDIQg=;
        b=PgMUuTXPW9ZKyRPL7EcmkPh2XrVPQEJA5XbBwGJV38XjfWEVFSBZLSC5j26Y7L6cB0
         79USyR8FAwFPZI+dCiBYZSY5JuP2BFNbupQazPwyTkV/v6vz9b3spMWICz37EvnJhRAd
         laiNxZZrBhW2CnGHmx4B2gSi1Y2V/54ImkorQi8rSja2xmkjc4UfKUT9+G1y0au/zfNc
         iJEXFUdWPOnPjhProMLLBEsf9+OdXhv/jzbAeS9LdG+1QTwHolbcKqTPw6wMJMv7XYH9
         DIG1qM4g3pcjhBIHJuq2+78vm38HT557rCqjaC0l6DmzbmPRG8k020UYVaLPS9gJvr8Z
         b9Gw==
X-Forwarded-Encrypted: i=1; AL+hErHNMY0QnE5AKSlLYd1VWlCQs48VSwPWmajHjauKQ7oh6CQlkFuMMqy58sN7riRIClF5fEYSsJ2+UnI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZNn9iK0fJv1tIft0RW/K/EVup7LgSE4B67gMBcy+5hPLkWdru
	QZQZmkkMnZSQj9LR1VfbdXsfSBAHR9nPNMmRyOXKNW1Hx6NIZwNn/VEX
X-Gm-Gg: AZFdTZfqyiKSB/ozAWcyxeJ3ewqMuda70UDc0pcCE30Eoo8MwxRbxB4QslSdMrSbx0U
	NvPUr6JHp0ITp2zt8Semuk7XFKiIdCbeczWCSBCTN6YhnYqcGlV2urWhUpgQJEAAU60+ANaWui9
	VzKAH12Lu4cC0bqj3C1j975h8YtDadaVB0vuRBaLJsqNn7KFhDNTwxA7thizjbW/J+BtuklIRlI
	2kr58DHetMuJ3OtWrfY1K4ER7HqX/GovZKxRLKHhrCorl7HEvV14sNcrKV2zMQFBAmWfpYlHMjy
	v4b0qgBJ6mJwrENeaP7cMDTzLNFKv1f69i3Ikkwsgdo0JMBjicavKPZS3n48UeuOYcAz37QJBBC
	Ne8sj89jShajM1hAz6UQGhXnCjQQKdaEQ2zfAtHM8VSxU2HJIP2T77AqZ94OJcfx/6e2qgQv//H
	zkIr2VwQhaV4JQyo3Yue0kn+u925JGifKBFXLPdDhC7gIeV1JvoJRZpniwtaZplmhHhrLe2XLyr
	T1kcm722McxTi7ktjcOsXCu98gJ9xNohmDKnUrkZP1qeVWhGLgQwMhk7IHj29cmYpaN1A4lMB8w
	cUtp+NE14Bdub6+W+4HdhQ37XXoOMmlX7B9oBc5TOf2fn9WNimaqZfYMsOo5QBoh+lAurpD8chx
	vWxqWXlaWW24wNK4JgLx89jDk3gM0Pb8Y1We1/6OWTfGSW4DvRPed4w11GwM+Gp1SdnIbCcxsG4
	Ov1IvqknphaX3CZUj+9e7+gsfdna1+fA0axqgEd8vPX69w3HjhO0gJpYsE9bUaRZYKNw==
X-Received: by 2002:a05:6000:2c0c:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e33ed50aa8mr6575862f8f.30.1797018141021;
        Fri, 11 Dec 2026 11:42:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:20 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Subject: [RFC PATCH 0/3] fuse, virtiofs: reclaim unused inodes at a
 connection watermark
Date: Fri, 11 Dec 2026 20:40:06 +0100
Message-Id: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
X-Mailing-List: virtio-fs@lists.linux.dev
List-Id: <virtio-fs.lists.linux.dev>
List-Post: <mailto:virtio-fs@lists.linux.dev>
List-Help: <mailto:virtio-fs+help@lists.linux.dev>
List-Subscribe: <mailto:virtio-fs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtio-fs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtio-fs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3cy8/JRU3aTSlPTUEt3i1LwUXQsjMxPztFTTJFPLZCWgvoKi1LT
 MCrCZ0UpBbs4gsQDHEGcPpViIbHFpUlZqcgnIWKXaWgBDknuwgwAAAA==
X-Change-ID: 20261211-inode-budget-send-82647fe5b59c
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Hi,

A virtiofs backend can hold a host file open for each node ID until the
guest drops its lookup references with FUSE_FORGET. These files hold
vnode references on macOS. In the Virtualization framework setups that
motivated this work, the VM retained descriptors after guest activity
ended and applications outside the VM reported ENFILE. The guest can
still have plenty of memory.

A host-side fix could release those resources earlier. Apple supplies
the affected backend as part of its Virtualization framework. FUSE
supports FUSE_NOTIFY_PRUNE. The v7.4-rc6 virtiofs guest driver provides
request queues and a high-priority queue, with no receive queue for
that notification. A guest-set watermark can initiate ordinary eviction
on this transport.

FUSE counts live guest inode objects. Above a nonzero watermark it asks
VFS to scan unused cache entries, aiming for an eighth below the
watermark. It backs off when the count stays high. Objects in use can
keep the count above the target. Zero disables budget-driven reclaim.
A later lookup of a reclaimed inode can cost another server request.

VFS keeps the memory-cgroup walk and checks the remaining demand between
nodes and cgroups. Each request is limited to the usual superblock scan
batch. The helper is exported to fuse only. Virtiofs exposes two device
attributes, inodes and inode_budget. A device-local mutex protects the
mounted connection while a sysfs callback uses it.

In software-emulated guests with memory cgroups and lock dependency
checking enabled, arm64 booted with built-in FUSE and virtiofs. Both
arm64 and 32-bit Arm also loaded fuse.ko and virtiofs.ko.
With virtiofsd 1.10.0, reading a 16-file fixture left 17 live guest
inodes. One policy write setting the watermark to 8 brought the count
to 6 in all three guests.
Files remained readable. A held submount retained the same connection
setting after the original mount detached. Final unmount withdrew it.

All measurements are from one MacBook Pro (MacBookPro18,2, Apple M1
Max, 64 GB). The KVM and macOS guests ran v7.4-rc6 with this series.
The emulated guests ran the same three patches on v7.4-rc1.

  KVM       Fedora Asahi Remix 45 host, kernel 7.3.4, 16K pages.
            arm64 guest, 4 vCPUs on the performance cores, 2 GB.
  macOS     macOS 27.2.1 (26B131) host. arm64 guest on the
            Virtualization framework (Lima, vmType vz), 6 vCPUs, 8 GB.
  Emulated  QEMU 8.2.2 TCG in an Ubuntu 24.04 arm64 VM on the same
            machine, virtiofsd 1.10.0. arm64 guests with -cpu max and
            a 32-bit Arm guest with -cpu cortex-a15.

On this tree, a 20,000-lookup workload gave the following increases in
open descriptors above each run's baseline.

  Host measurement                              Off  Watermark 4,096
  Asahi KVM, virtiofsd 1.15.0, sampled peak  20,032            3,895
  macOS, VM process, after the walk          20,101            3,925

With 5,000 files held open on KVM and a watermark of 1,000, the guest
counted 5,005 inodes after the walk and 1,002 at the first sample after
release. In one run per setting, the first walk took 21 and 16 guest
system ticks with the watermark and 4 and 14 with the policy off.

Open questions

- Is the scoped VFS reclaim helper an appropriate interface for FUSE?
- Under software emulation an idle guest stayed above its watermark for
  30 seconds. A further pass reclaimed entries in a traced run. Should
  the worker recheck when inodes become unused after backoff?
- Should inode accounting be limited to transports that expose a budget?
- Are a connection-wide setting and a live guest inode count the right ABI?

The host observations are discussed in Apple Feedback FB25936171 and
the linked reports.

https://developer.apple.com/forums/thread/741572
https://github.com/docker/desktop-feedback/issues/218

Claude opus 5.5 & fable 5.2 assisted with the original implementation
and measurement tools.
Codex astra 6.2 assisted with the revision, code review, builds and
guest checks.
I've reviewed to the best of my ability.

---
Lachlan MacKenzie (3):
      fuse: reclaim unused inodes above a connection watermark
      virtiofs: expose an inode budget for the mounted connection
      Documentation: virtiofs: describe the connection inode watermark

 Documentation/ABI/testing/sysfs-fs-virtiofs |  22 +++++
 Documentation/filesystems/virtiofs.rst      |  27 ++++++
 fs/fuse/fuse_i.h                            |  24 ++++++
 fs/fuse/inode.c                             | 126 ++++++++++++++++++++++++++++
 fs/fuse/virtio_fs.c                         | 100 +++++++++++++++++++++-
 fs/super.c                                  |  68 +++++++++++++--
 include/linux/fs.h                          |   2 +
 7 files changed, 362 insertions(+), 7 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-inode-budget-send-82647fe5b59c

Best regards,
--  
Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>

